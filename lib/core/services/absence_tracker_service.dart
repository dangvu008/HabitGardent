/// File: absence_tracker_service.dart | Purpose: Detect silent churn via absence curve and manage notification tones | Layer: Core/Service | Domain: Retention | Deps: StorageService, AppConstants
library;

import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/storage_service.dart';

/// [Domain:Retention] P0 — Absence Curve: Prevents silent churn by adjusting
/// notification tone as absence grows, then stopping notifications entirely
/// after [AppConstants.absenceStopNotificationDays] days.
///
/// Curve:
///   D0–D2   : Normal reminders
///   D3–D6   : Softer, encouraging tone ("Your garden misses you")
///   D7–D13  : Single "Come back" notification only
///   D14+    : Stop all notifications (user has likely left)
///
/// On app open → record today, reset absence curve.
enum AbsencePhase {
  /// App was opened today or recently (< 3 days).
  active,

  /// 3–6 days absent — soften notification tone.
  softReminder,

  /// 7–13 days absent — single "Come back" notification.
  comeBackPrompt,

  /// 14+ days absent — notifications suppressed.
  suppressed,
}

class AbsenceTrackerService {
  AbsenceTrackerService._();

  static DateTime? _lastOpenDate;

  /// [Domain:Retention] STEP 1: Called on every app foreground resume.
  static Future<void> recordAppOpen() async {
    final now = DateTime.now();
    _lastOpenDate = now;
    await StorageService.write(
      AppConstants.keyLastAppOpenDate,
      now.toIso8601String(),
    );
  }

  /// [Domain:Retention] STEP 2: Load persisted last-open date on startup.
  static Future<void> initialize() async {
    final raw = await StorageService.read(AppConstants.keyLastAppOpenDate);
    if (raw != null) {
      _lastOpenDate = DateTime.tryParse(raw);
    }
  }

  /// [Domain:Retention] STEP 3: Compute current absence phase.
  static AbsencePhase currentPhase() {
    if (_lastOpenDate == null) return AbsencePhase.softReminder;
    final daysSinceOpen = DateTime.now().difference(_lastOpenDate!).inDays;

    if (daysSinceOpen < AppConstants.absenceSoftNotificationDays) {
      return AbsencePhase.active;
    } else if (daysSinceOpen < AppConstants.absenceComeBackNotificationDays) {
      return AbsencePhase.softReminder;
    } else if (daysSinceOpen < AppConstants.absenceStopNotificationDays) {
      return AbsencePhase.comeBackPrompt;
    }
    return AbsencePhase.suppressed;
  }

  /// Returns the appropriate notification body text for the absence phase.
  static String notificationBody(AbsencePhase phase,
      {String gardenName = 'Vườn của bạn'}) {
    switch (phase) {
      case AbsencePhase.active:
        return 'Tưới cây hôm nay nhé!';
      case AbsencePhase.softReminder:
        return '$gardenName đang nhớ bạn. Chỉ 2 phút thôi!';
      case AbsencePhase.comeBackPrompt:
        return '$gardenName đang ngủ đông. Bạn có muốn quay lại không? 💤';
      case AbsencePhase.suppressed:
        // Caller should NOT send any notification in this phase.
        return '';
    }
  }

  static int get daysSinceLastOpen {
    if (_lastOpenDate == null) return 999;
    return DateTime.now().difference(_lastOpenDate!).inDays;
  }
}
