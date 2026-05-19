/// File: habit.dart | Purpose: Core habit domain entity | Layer: Domain | Domain: Habit | Deps: freezed
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit.freezed.dart';
part 'habit.g.dart';

enum HabitType { good, bad }

enum HabitFrequency { daily, weekly, custom }

enum PlantType { rose, oak, bamboo, sakura }

enum PlantStage { seed, sprout, sapling, tree, bloom }

/// [Domain:Habit] STEP 1: Plant health states derived from consecutive miss days.
/// NEVER use 'dead' — worst state is Hibernating (dormant, recoverable).
enum PlantHealthState {
  /// 0 miss days — thriving
  healthy,

  /// 1 miss day — needs attention
  thirsty,

  /// 2 miss days — visible decay
  wilting,

  /// 3–6 miss days — dormant, needs 2 quests to recover
  dormant,

  /// 7+ miss days — deep dormant, needs Replant Ceremony
  hibernating,

  /// Habit mastered (90+ consecutive days) — trophy state, no check-in needed
  mastered,

  /// Seasonal habit in off-season — no decay applied
  seasonalRest,
}

/// [Domain:Habit] STEP 2: Log source to support offline-wins conflict resolution.
enum LogSource { userDevice, server, offlineSync }

@freezed
class Habit with _$Habit {
  const factory Habit({
    required String id,
    required String userId,
    required String title,
    @Default('') String description,

    /// Journey-framed WHY ("Tôi đang trở thành...") not identity-fixed.
    @Default('') String whyReason,
    @Default(HabitType.good) HabitType type,
    @Default(HabitFrequency.daily) HabitFrequency frequency,
    @Default(1) int targetCount,
    @Default('times') String unit,

    /// Reminder window start (HH:mm format).
    String? reminderTimeStart,

    /// Reminder window end (HH:mm). If null, exact time from reminderTimeStart.
    String? reminderTimeEnd,
    int? stackOrder,
    String? stackParentId,

    // ── Streak / Score ──────────────────────────────────────────────────────
    @Default(0) int currentStreak,
    @Default(0) int bestStreak,

    /// Consistency score: percentage of completions over last 30 days (0–100).
    /// PRIMARY metric — never resets.
    @Default(0) int consistencyScore30,

    /// For anti-habits: lifetime clean days (never resets on relapse).
    @Default(0) int lifetimeCleanDays,

    // ── Plant ───────────────────────────────────────────────────────────────
    @Default(PlantType.oak) PlantType plantType,
    @Default(PlantStage.seed) PlantStage plantStage,
    @Default(PlantHealthState.healthy) PlantHealthState plantHealthState,
    // plantHealth removed — now a computed getter from consecutiveMissDays.
    /// Consecutive miss days — drives plantHealthState transitions (SINGLE SOURCE OF TRUTH).
    @Default(0) int consecutiveMissDays,

    // ── Recovery / Life Happens ─────────────────────────────────────────────
    /// Number of times "Life Happens" mode was activated this calendar year.
    @Default(0) int lifeHappensUsedThisYear,

    /// If non-null, the garden is paused until this date (Life Happens active).
    DateTime? lifeHappensPausedUntil,

    /// Skip budget remaining this month (resets monthly, max = 3).
    @Default(3) int skipBudgetRemaining,
    DateTime? lastSkipBudgetReset,

    // ── Recurrence Pattern ─────────────────────────────────────────────────
    /// Days of week this habit is active (1=Mon, 7=Sun). Empty = every day.
    /// Only used when frequency == HabitFrequency.custom.
    @Default([]) List<int> activeDays,

    // ── Seasonal ────────────────────────────────────────────────────────────
    /// If true, habit only counts in specific months.
    @Default(false) bool isSeasonal,

    /// 1-based month indices when habit is active (e.g. [3,4,5,6,7,8,9,10]).
    @Default([]) List<int> activeMonths,

    // ── State ───────────────────────────────────────────────────────────────
    @Default(true) bool isActive,

    /// Hard limit: habit is locked from onboarding until day 14.
    @Default(false) bool isInWaitlist,
    required DateTime createdAt,

    // ── Timezone anchor ─────────────────────────────────────────────────────
    /// IANA timezone string captured at habit creation (e.g. 'Asia/Ho_Chi_Minh').
    /// Used to normalise logDate comparisons — avoids travel timezone bugs.
    @Default('Asia/Ho_Chi_Minh') String ownerTimezone,

    /// Hour (0–23) at which the "day" resets for this user. Default 0 = midnight.
    @Default(0) int dayResetHour,
  }) = _Habit;

  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);

  /// Private constructor required for custom computed getters.
  // ignore: unused_element
  const Habit._();

  // ── Computed Getters (derived from consecutiveMissDays) ──────────────────

  /// Visual health percentage (0–100) for UI animations/progress bars.
  /// Derived from [consecutiveMissDays] — NOT stored independently.
  /// Formula: 100 - (missDays * 14), clamped to [0, 100].
  int get plantHealth => (100 - (consecutiveMissDays * 14)).clamp(0, 100);
}
