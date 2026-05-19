/// File: timezone_service.dart | Purpose: Timezone-safe 'today' boundary for all habit date comparisons | Layer: Core/Service | Domain: Habit | Deps: StorageService, AppConstants, timezone
library;

import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/storage_service.dart';

/// [Domain:Timezone] STEP 1: Centralises all "what day is today?" logic.
///
/// WHY: Device timezone changes when user travels. A user completing a habit
/// at 23:30 VN time while in Tokyo (UTC+9, VN is UTC+7) would have their
/// device report the log as belonging to the *next day* — causing an
/// undeserved miss. This service anchors to the registered timezone.
class TimezoneService {
  TimezoneService._();

  static String _userTimezone = AppConstants.defaultTimezone;
  static int _dayResetHour = 0;

  /// Call once at app startup. Initializes timezone database and reads persisted prefs.
  static Future<void> initialize() async {
    tz_data.initializeTimeZones();

    _userTimezone =
        await StorageService.read(AppConstants.keyUserTimezone) ??
            AppConstants.defaultTimezone;
    final resetHourStr =
        await StorageService.read(AppConstants.keyDayResetHour);
    _dayResetHour = int.tryParse(resetHourStr ?? '0') ?? 0;
  }

  static String get userTimezone => _userTimezone;
  static int get dayResetHour => _dayResetHour;

  /// [Domain:Timezone] STEP 2: Persist user timezone (set once at onboarding).
  static Future<void> setUserTimezone(String ianaTimezone) async {
    _userTimezone = ianaTimezone;
    await StorageService.write(AppConstants.keyUserTimezone, ianaTimezone);
  }

  /// [Domain:Timezone] STEP 3: Persist custom day-reset hour (0–23).
  static Future<void> setDayResetHour(int hour) async {
    assert(hour >= 0 && hour <= 23, 'dayResetHour must be 0–23');
    _dayResetHour = hour;
    await StorageService.write(
        AppConstants.keyDayResetHour, hour.toString());
  }

  /// [Domain:Timezone] STEP 4: Returns a normalised "logical date" string (yyyy-MM-dd)
  /// anchored to the user's registered timezone, not device timezone.
  ///
  /// If [resetHour] > 0, a timestamp before that hour on calendar date D
  /// is considered part of logical date D-1 (e.g. night-owl resets at 02:00).
  ///
  /// [overrideTimezone] and [overrideResetHour] allow per-habit overrides
  /// (falls back to user-level defaults when null).
  static String logicalDateString(
    DateTime utcTimestamp, [
    String? overrideTimezone,
    int? overrideResetHour,
  ]) {
    final tzName = overrideTimezone ?? _userTimezone;
    final resetHour = overrideResetHour ?? _dayResetHour;

    final localTime = _toLocalTime(utcTimestamp, tzName);

    final adjustedTime =
        localTime.hour < resetHour && resetHour > 0
            ? localTime.subtract(const Duration(days: 1))
            : localTime;

    return '${adjustedTime.year.toString().padLeft(4, '0')}-'
        '${adjustedTime.month.toString().padLeft(2, '0')}-'
        '${adjustedTime.day.toString().padLeft(2, '0')}';
  }

  /// Returns true if [logDate] belongs to "today" in the user's logical calendar.
  static bool isLogicalToday(DateTime logDate) {
    final now = DateTime.now().toUtc();
    return logicalDateString(logDate.toUtc()) == logicalDateString(now);
  }

  /// Returns true if [logDate] belongs to "yesterday" in the user's logical calendar.
  static bool isLogicalYesterday(DateTime logDate) {
    final yesterday = DateTime.now().toUtc().subtract(const Duration(days: 1));
    return logicalDateString(logDate.toUtc()) ==
        logicalDateString(yesterday);
  }

  /// [Domain:Timezone] STEP 5: Detect timezone drift. Returns offset difference in hours.
  /// If > [AppConstants.timezoneWarningThresholdHours], caller should warn user.
  static int detectTimezoneDriftHours() {
    final deviceOffsetHours = DateTime.now().timeZoneOffset.inHours;
    final location = _getLocation(_userTimezone);
    final now = tz.TZDateTime.now(location);
    final storedOffsetHours = now.timeZoneOffset.inHours;
    return (deviceOffsetHours - storedOffsetHours).abs();
  }

  /// Get current local time in the user's registered timezone.
  static DateTime nowInUserTimezone() {
    final location = _getLocation(_userTimezone);
    return tz.TZDateTime.now(location);
  }

  // ─── Private helpers ────────────────────────────────────────────────────────

  /// Converts a UTC DateTime to local time in the given IANA timezone.
  /// Handles DST correctly via the `timezone` package.
  static DateTime _toLocalTime(DateTime utcTime, String ianaName) {
    final location = _getLocation(ianaName);
    return tz.TZDateTime.from(utcTime.toUtc(), location);
  }

  /// Safely get a timezone Location, falling back to default if not found.
  static tz.Location _getLocation(String ianaName) {
    try {
      return tz.getLocation(ianaName);
    } catch (_) {
      return tz.getLocation(AppConstants.defaultTimezone);
    }
  }
}
