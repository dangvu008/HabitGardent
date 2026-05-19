/// File: notification_service.dart | Purpose: Schedule & cancel per-habit reminder notifications | Layer: Core/Service | Domain: Notification | Deps: flutter_local_notifications, timezone, Habit entity
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:habit_garden/domain/entities/habit.dart';

/// [Domain:Notification] STEP 1: Singleton wrapper around flutter_local_notifications.
///
/// Design decisions:
/// - Each habit gets a deterministic notification ID derived from its UUID hash,
///   so we can cancel/reschedule without persisting a separate ID map.
/// - All times are scheduled in the *user's registered IANA timezone* to avoid
///   DST & travel bugs — mirrors the TimezoneService pattern.
/// - We use [AndroidScheduleMode.exactAllowWhileIdle] for reliability on Android 12+
///   (requires SCHEDULE_EXACT_ALARM permission declared in manifest).
class NotificationService {
  NotificationService._();

  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  /// GoRouter instance injected at startup — used to navigate on notification tap.
  /// Stored as a plain reference; NotificationService never imports the provider layer.
  static GoRouter? _router;

  // ─── Channel config ────────────────────────────────────────────────────────

  static const _channelId = 'habit_reminder';
  static const _channelName = 'Nhắc nhở thói quen';
  static const _channelDesc = 'Nhắc nhở hàng ngày để duy trì thói quen của bạn';

  // ─── Init ─────────────────────────────────────────────────────────────────

  /// Call once in main() AFTER TimezoneService.initialize().
  static Future<void> initialize() async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    _initialized = true;
  }

  /// Request OS-level permission (Android 13+ / iOS).
  /// Returns true if granted or already granted.
  static Future<bool> requestPermission() async {
    try {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        final granted = await android.requestNotificationsPermission();
        return granted ?? false;
      }

      final ios = _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        final granted = await ios.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        return granted ?? false;
      }
    } catch (e) {
      debugPrint('[NotificationService] requestPermission error: $e');
    }
    return false;
  }

  /// Inject the GoRouter after ProviderScope is available.
  /// Called from HabitGardenApp.build() — safe to call multiple times.
  static void setRouter(GoRouter router) {
    _router = router;
  }

  // ─── Schedule ──────────────────────────────────────────────────────────────

  /// Schedule (or reschedule) a daily reminder for [habit].
  ///
  /// Requires [habit.reminderTimeStart] in "HH:mm" format.
  /// Uses [habit.ownerTimezone] to anchor the notification time.
  /// Safe to call on create AND update — always cancels previous before scheduling.
  static Future<void> scheduleHabitReminder(Habit habit) async {
    if (habit.reminderTimeStart == null) return;

    final timeParts = habit.reminderTimeStart!.split(':');
    if (timeParts.length != 2) return;

    final hour = int.tryParse(timeParts[0]);
    final minute = int.tryParse(timeParts[1]);
    if (hour == null || minute == null) return;

    // Always cancel the existing notification first to avoid duplicates.
    await cancelHabitReminder(habit.id);

    final notifId = _habitNotifId(habit.id);
    final location = _getLocation(habit.ownerTimezone);
    final scheduledTime = _nextInstanceOf(hour, minute, location);

    final androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      styleInformation: BigTextStyleInformation(
        habit.whyReason.isNotEmpty
            ? habit.whyReason
            : 'Đã đến giờ chăm sóc vườn của bạn! 🌱',
      ),
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    try {
      await _plugin.zonedSchedule(
        notifId,
        _buildTitle(habit),
        _buildBody(habit),
        scheduledTime,
        NotificationDetails(android: androidDetails, iOS: iosDetails),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time, // repeat daily
        payload: habit.id,
      );
      debugPrint('[NotificationService] Scheduled "${ habit.title}" at $hour:$minute (${habit.ownerTimezone})');
    } catch (e) {
      debugPrint('[NotificationService] scheduleHabitReminder error: $e');
    }
  }

  /// Cancel the reminder for a specific habit.
  static Future<void> cancelHabitReminder(String habitId) async {
    await _plugin.cancel(_habitNotifId(habitId));
  }

  /// Cancel ALL scheduled notifications (e.g. on sign-out).
  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  /// Reschedule all active habits — call when user changes timezone or dayResetHour.
  static Future<void> rescheduleAll(List<Habit> habits) async {
    await cancelAll();
    for (final h in habits) {
      if (h.isActive && h.reminderTimeStart != null) {
        await scheduleHabitReminder(h);
      }
    }
  }

  // ─── Private helpers ───────────────────────────────────────────────────────

  /// Deterministic notification ID from habit UUID (no persistence needed).
  static int _habitNotifId(String habitId) =>
      habitId.hashCode.abs() % 100000;

  /// Get the next TZDateTime for a given HH:mm in a specific timezone.
  static tz.TZDateTime _nextInstanceOf(
      int hour, int minute, tz.Location location) {
    final now = tz.TZDateTime.now(location);
    var scheduled = tz.TZDateTime(location, now.year, now.month, now.day, hour, minute);

    // [Domain:Notification] STEP 2: If the time already passed today, schedule for tomorrow.
    if (scheduled.isBefore(now.add(const Duration(seconds: 5)))) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  /// Safely get a timezone Location, falling back to Asia/Ho_Chi_Minh.
  static tz.Location _getLocation(String ianaName) {
    try {
      return tz.getLocation(ianaName);
    } catch (_) {
      return tz.getLocation('Asia/Ho_Chi_Minh');
    }
  }

  /// Build notification title from habit state.
  static String _buildTitle(Habit habit) {
    switch (habit.plantHealthState) {
      case PlantHealthState.wilting:
      case PlantHealthState.dormant:
      case PlantHealthState.hibernating:
        return '🥀 "${habit.title}" cần bạn!';
      case PlantHealthState.thirsty:
        return '💧 "${habit.title}" đang khát!';
      case PlantHealthState.mastered:
        return '🏆 Duy trì thành tích: ${habit.title}';
      default:
        return '🌱 Đến giờ: ${habit.title}';
    }
  }

  /// Build notification body from habit context.
  static String _buildBody(Habit habit) {
    if (habit.currentStreak > 0) {
      return 'Chuỗi ${habit.currentStreak} ngày 🔥 — đừng để đứt mạch!';
    }
    if (habit.whyReason.isNotEmpty) {
      return habit.whyReason;
    }
    return 'Chăm sóc vườn của bạn hôm nay 🌿';
  }

  static void _onNotificationTap(NotificationResponse response) {
    // [Domain:Notification] STEP 5: Deep-link to habit detail on tap.
    final habitId = response.payload;
    if (habitId != null && habitId.isNotEmpty && _router != null) {
      _router!.push('/habit/$habitId');
    } else {
      debugPrint('[NotificationService] Notification tapped but no router/payload: ${response.payload}');
    }
  }
}
