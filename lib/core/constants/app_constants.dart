/// File: app_constants.dart | Purpose: App-wide configuration constants | Layer: Core | Domain: Config | Deps: none
library;

class AppConstants {
  AppConstants._();

  // ── App Info ────────────────────────────────────────────────────────────────────
  static const String appName = 'Habit Garden';
  static const String appVersion = '1.0.0';

  // ── Onboarding Guardrails ────────────────────────────────────────────────────────
  /// Hard limit of active habits during first [onboardingLockDays] days.
  static const int maxActiveHabitsOnboarding = 3;

  /// After this many days, users can add up to [maxActiveHabits] habits.
  static const int onboardingLockDays = 14;

  /// Absolute max habits for experienced users.
  static const int maxActiveHabits = 7;

  // ── Plant Health & Recovery (Recovery-First Design) ───────────────────────
  // healthPointsMax, healthPointsPerCompletion, healthPointsLostPerMiss REMOVED.
  // plantHealth is now a computed getter from consecutiveMissDays (P0-1 fix).
  static const int daysToAdvanceStage = 7;
  static const int daysToBloom = 30;

  /// Days to reach Mastered (trophy) state — 90 consecutive days.
  static const int daysToMaster = 90;
  // NEVER use "consecutiveMissesToDie" — plants NEVER die permanently.
  static const int missesToThirsty = 1;
  static const int missesToWilting = 2;
  static const int missesToDormant = 3;
  static const int missesToHibernating = 7;

  /// Recovery quests needed per state.
  static const int recoveryQuestsThirsty = 1;
  static const int recoveryQuestsWilting = 1;
  static const int recoveryQuestsDormant = 2;
  static const int recoveryQuestsHibernating = 3;
  static const int shieldsPerWeek = 1;

  // ── Skip & Life Happens ────────────────────────────────────────────────────
  /// Max skip-days per habit per month (neutral — not miss, not done).
  static const int maxSkipsPerMonth = 3;

  /// Max times a user can activate "Life Happens" mode per calendar year.
  static const int maxLifeHappensPerYear = 3;

  // ── Consistency Score ─────────────────────────────────────────────────────
  /// Number of days in the consistency score window (primary metric).
  static const int consistencyWindowDays = 30;

  // ── Absence Curve (Silent Churn Prevention) ──────────────────────────────
  /// After this many days of no app open, soften notification tone.
  static const int absenceSoftNotificationDays = 3;

  /// After this many days, send single "Come back" notification.
  static const int absenceComeBackNotificationDays = 7;

  /// After this many days, stop all notifications (user has left).
  static const int absenceStopNotificationDays = 14;

  // ── Timezone ─────────────────────────────────────────────────────────────
  static const String defaultTimezone = 'Asia/Ho_Chi_Minh';

  /// Warn user if device timezone differs from user_timezone by more than this many hours.
  static const int timezoneWarningThresholdHours = 3;

  // ── XP System ────────────────────────────────────────────────────────────
  static const int xpPerCompletion = 10;
  static const int xpPerRecoveryQuest =
      15; // Recovery feels earned, not punished
  static const int xpBonusStreak7 = 50;
  static const int xpBonusStreak30 = 200;
  static const int xpBonusStackComplete = 25;
  static const int xpBonusMastered = 500;
  static const int xpPerLevel = 100;

  // ── Buddy System ──────────────────────────────────────────────────────────
  static const int maxBuddyPairs = 3;

  // ── Notifications ─────────────────────────────────────────────────────────
  static const int streakRiskHoursBeforeMidnight = 2;

  /// Minutes to wait before sending a follow-up notification if first is dismissed.
  static const int notificationFollowUpMinutes = 30;

  // ── Storage Keys ─────────────────────────────────────────────────────────
  static const String keyOnboardingComplete = 'onboarding_complete';
  static const String keyOnboardingStartDate = 'onboarding_start_date';
  static const String keyThemeMode = 'theme_mode';
  static const String keyUserId = 'user_id';
  static const String keyAuthToken = 'auth_token';
  static const String keyUserTimezone = 'user_timezone';
  static const String keyDayResetHour = 'day_reset_hour';
  static const String keyLastAppOpenDate = 'last_app_open_date';

  /// JSON-encoded list of pending HabitLog IDs (WAL queue).
  static const String keyPendingCheckInQueue = 'pending_checkin_queue';
}
