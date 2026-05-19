import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/check_in_queue_service.dart';
import 'package:habit_garden/core/services/notification_service.dart';
import 'package:habit_garden/core/services/timezone_service.dart';
import 'package:habit_garden/data/repositories/habit_repository.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/domain/entities/habit_log.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

final activeHabitsProvider =
    StateNotifierProvider<HabitListNotifier, List<Habit>>(
  (ref) => HabitListNotifier(),
);

final todayLogsProvider =
    StateNotifierProvider<TodayLogsNotifier, List<HabitLog>>(
  (ref) => TodayLogsNotifier(),
);

final habitActionsProvider = Provider<HabitActionsNotifier>(
  (ref) => HabitActionsNotifier(ref),
);

class HabitListNotifier extends StateNotifier<List<Habit>> {
  HabitListNotifier() : super(HabitRepository.loadHabits()) {
    _maybeResetSkipBudgets();
  }

  /// P0-3 FIX: Reset skip budget for all habits if the calendar month has changed
  /// since the last reset. Runs once on app startup (when habits are loaded).
  void _maybeResetSkipBudgets() {
    final now = DateTime.now();
    bool anyChanged = false;

    state = state.map((habit) {
      final lastReset = habit.lastSkipBudgetReset;
      // Reset if never reset, or if current month/year differs from last reset.
      if (lastReset == null ||
          now.month != lastReset.month ||
          now.year != lastReset.year) {
        anyChanged = true;
        return habit.copyWith(
          skipBudgetRemaining: AppConstants.maxSkipsPerMonth,
          lastSkipBudgetReset: now,
        );
      }
      return habit;
    }).toList();

    if (anyChanged) {
      HabitRepository.saveHabits(state);
    }
  }

  void addHabit(Habit habit) {
    state = [...state, habit];
    HabitRepository.saveHabits(state);
  }

  void updateHabit(Habit habit) {
    state = state.map((h) => h.id == habit.id ? habit : h).toList();
    HabitRepository.saveHabits(state);
  }

  void deleteHabit(String id) {
    state = state.where((h) => h.id != id).toList();
    HabitRepository.saveHabits(state);
    // [Domain:Notification] Cancel any pending reminder when habit is deleted.
    NotificationService.cancelHabitReminder(id);
  }

  void toggleActive(String id) {
    state = state.map((h) {
      if (h.id == id) return h.copyWith(isActive: !h.isActive);
      return h;
    }).toList();
    HabitRepository.saveHabits(state);
  }
}

class TodayLogsNotifier extends StateNotifier<List<HabitLog>> {
  TodayLogsNotifier() : super(HabitRepository.loadLogs()) {
    _drainPendingCheckIns();
  }

  /// P0-4 FIX: WAL drain — replay any pending check-ins that were enqueued
  /// but never committed (app crashed between enqueue and dequeue).
  Future<void> _drainPendingCheckIns() async {
    if (!CheckInQueueService.hasPending()) return;

    final pendingKeys = List<String>.from(CheckInQueueService.pendingKeys);
    for (final key in pendingKeys) {
      // Idempotency: skip if a log with this key already exists.
      final alreadyExists = state.any((log) => log.idempotencyKey == key);
      if (alreadyExists) {
        await CheckInQueueService.dequeue(key);
        continue;
      }

      // Parse habitId from key format: "habitId_ISO8601timestamp"
      // Key format: ${habit.id}_${DateTime.now().toUtc().toIso8601String()}
      final underscoreIdx = key.indexOf('_');
      if (underscoreIdx <= 0) {
        // Malformed key — dequeue and skip.
        await CheckInQueueService.dequeue(key);
        continue;
      }
      final habitId = key.substring(0, underscoreIdx);
      final timestampStr = key.substring(underscoreIdx + 1);
      final timestamp = DateTime.tryParse(timestampStr) ?? DateTime.now();

      // Create the missing log.
      final log = HabitLog(
        id: _uuid.v4(),
        habitId: habitId,
        logDate: timestamp,
        completedCount: 1,
        completedAt: timestamp,
        idempotencyKey: key,
        source: LogSource.offlineSync,
        status: LogStatus.committed,
      );

      state = [...state, log];
      await CheckInQueueService.dequeue(key);
    }

    // Persist all recovered logs at once.
    if (pendingKeys.isNotEmpty) {
      HabitRepository.saveLogs(state);
    }
  }

  void addLog(HabitLog log) {
    state = [...state, log];
    HabitRepository.saveLogs(state);
  }

  void removeLog(String habitId,
      {String? ownerTimezone, int dayResetHour = 0}) {
    final todayStr = TimezoneService.logicalDateString(
      DateTime.now().toUtc(),
      ownerTimezone,
      dayResetHour,
    );
    state = state.where((log) {
      if (log.habitId != habitId) return true;
      final logStr = TimezoneService.logicalDateString(
        log.logDate.toUtc(),
        ownerTimezone,
        dayResetHour,
      );
      return logStr != todayStr;
    }).toList();
    HabitRepository.saveLogs(state);
  }

  bool isCompletedToday(String habitId,
      {String? ownerTimezone, int dayResetHour = 0}) {
    final todayStr = TimezoneService.logicalDateString(
      DateTime.now().toUtc(),
      ownerTimezone,
      dayResetHour,
    );
    return state.any((log) {
      if (log.habitId != habitId) return false;
      final logStr = TimezoneService.logicalDateString(
        log.logDate.toUtc(),
        ownerTimezone,
        dayResetHour,
      );
      return logStr == todayStr;
    });
  }

  /// P0-5: Get today's log for a habit (null if none exists).
  HabitLog? getTodayLog(String habitId,
      {String? ownerTimezone, int dayResetHour = 0}) {
    final todayStr = TimezoneService.logicalDateString(
      DateTime.now().toUtc(),
      ownerTimezone,
      dayResetHour,
    );
    for (final log in state) {
      if (log.habitId != habitId) continue;
      final logStr = TimezoneService.logicalDateString(
        log.logDate.toUtc(),
        ownerTimezone,
        dayResetHour,
      );
      if (logStr == todayStr) return log;
    }
    return null;
  }

  /// P0-5: Update an existing log's completedCount in place.
  void updateLog(HabitLog updatedLog) {
    state = state.map((l) => l.id == updatedLog.id ? updatedLog : l).toList();
    HabitRepository.saveLogs(state);
  }
}

class HabitActionsNotifier {
  HabitActionsNotifier(this.ref);

  final Ref ref;

  Future<void> toggleCompletion(Habit habit) async {
    final logsNotifier = ref.read(todayLogsProvider.notifier);
    final habitsNotifier = ref.read(activeHabitsProvider.notifier);
    final allLogs = ref.read(todayLogsProvider);
    final isCompleted = logsNotifier.isCompletedToday(
      habit.id,
      ownerTimezone: habit.ownerTimezone,
      dayResetHour: habit.dayResetHour,
    );

    if (isCompleted) {
      logsNotifier.removeLog(
        habit.id,
        ownerTimezone: habit.ownerTimezone,
        dayResetHour: habit.dayResetHour,
      );
      habitsNotifier.updateHabit(
        habit.copyWith(
          currentStreak: habit.currentStreak > 0 ? habit.currentStreak - 1 : 0,
          // plantHealth is now computed from consecutiveMissDays — no need to set manually.
          consecutiveMissDays: (habit.consecutiveMissDays + 1),
        ),
      );
    } else {
      final idempotencyKey =
          '${habit.id}_${DateTime.now().toUtc().toIso8601String()}';

      await CheckInQueueService.enqueue(idempotencyKey);

      final log = HabitLog(
        id: _uuid.v4(),
        habitId: habit.id,
        logDate: DateTime.now(),
        completedCount: 1,
        completedAt: DateTime.now(),
        idempotencyKey: idempotencyKey,
      );
      logsNotifier.addLog(log);

      final newStreak = habit.currentStreak + 1;
      final newBestStreak =
          newStreak > habit.bestStreak ? newStreak : habit.bestStreak;

      PlantStage newStage = habit.plantStage;
      if (newStreak >= AppConstants.daysToBloom &&
          habit.plantStage != PlantStage.bloom) {
        newStage = PlantStage.bloom;
      } else if (newStreak >= 21 &&
          habit.plantStage.index < PlantStage.tree.index) {
        newStage = PlantStage.tree;
      } else if (newStreak >= 14 &&
          habit.plantStage.index < PlantStage.sapling.index) {
        newStage = PlantStage.sapling;
      } else if (newStreak >= AppConstants.daysToAdvanceStage &&
          habit.plantStage.index < PlantStage.sprout.index) {
        newStage = PlantStage.sprout;
      }

      // Calculate consistency score (last 30 days, frequency-aware denominator)
      final consistencyScore = _calculateConsistencyScore(habit, allLogs);

      // Determine plant health state based on consecutive miss days
      const newMissDays = 0; // Just completed, reset miss days
      final healthState = _deriveHealthState(newMissDays);

      habitsNotifier.updateHabit(
        habit.copyWith(
          currentStreak: newStreak,
          bestStreak: newBestStreak,
          // plantHealth is now a computed getter — only set consecutiveMissDays.
          plantStage: newStage,
          plantHealthState: healthState,
          consecutiveMissDays: newMissDays,
          consistencyScore30: consistencyScore,
        ),
      );

      await CheckInQueueService.dequeue(idempotencyKey);
    }
  }

  /// P0-5 FIX: Increment completion count for habits with targetCount > 1.
  /// Supports partial progress (e.g., "drink 5/8 glasses").
  /// Only triggers streak/stage advancement when completedCount >= targetCount.
  Future<void> incrementCompletion(Habit habit) async {
    final logsNotifier = ref.read(todayLogsProvider.notifier);
    final habitsNotifier = ref.read(activeHabitsProvider.notifier);
    final allLogs = ref.read(todayLogsProvider);

    final existingLog = logsNotifier.getTodayLog(
      habit.id,
      ownerTimezone: habit.ownerTimezone,
      dayResetHour: habit.dayResetHour,
    );

    if (existingLog != null) {
      // Already have a log today — increment count.
      final newCount = existingLog.completedCount + 1;
      final updatedLog = existingLog.copyWith(
        completedCount: newCount,
        completedAt: DateTime.now(),
      );
      logsNotifier.updateLog(updatedLog);

      // Check if just reached target (transition from incomplete → complete).
      final wasComplete = existingLog.completedCount >= habit.targetCount;
      final isNowComplete = newCount >= habit.targetCount;

      if (!wasComplete && isNowComplete) {
        // First time reaching target today — award streak/stage.
        _awardCompletion(habit, habitsNotifier, allLogs);
      }
    } else {
      // No log today — create one with count=1.
      final idempotencyKey =
          '${habit.id}_${DateTime.now().toUtc().toIso8601String()}';
      await CheckInQueueService.enqueue(idempotencyKey);

      final log = HabitLog(
        id: _uuid.v4(),
        habitId: habit.id,
        logDate: DateTime.now(),
        completedCount: 1,
        completedAt: DateTime.now(),
        idempotencyKey: idempotencyKey,
      );
      logsNotifier.addLog(log);

      // If targetCount is 1, this single increment completes it.
      if (habit.targetCount <= 1) {
        _awardCompletion(habit, habitsNotifier, allLogs);
      }

      await CheckInQueueService.dequeue(idempotencyKey);
    }
  }

  /// Award streak, stage, and health state when a habit is fully completed.
  void _awardCompletion(
      Habit habit, HabitListNotifier habitsNotifier, List<HabitLog> allLogs) {
    final newStreak = habit.currentStreak + 1;
    final newBestStreak =
        newStreak > habit.bestStreak ? newStreak : habit.bestStreak;

    PlantStage newStage = habit.plantStage;
    if (newStreak >= AppConstants.daysToBloom &&
        habit.plantStage != PlantStage.bloom) {
      newStage = PlantStage.bloom;
    } else if (newStreak >= 21 &&
        habit.plantStage.index < PlantStage.tree.index) {
      newStage = PlantStage.tree;
    } else if (newStreak >= 14 &&
        habit.plantStage.index < PlantStage.sapling.index) {
      newStage = PlantStage.sapling;
    } else if (newStreak >= AppConstants.daysToAdvanceStage &&
        habit.plantStage.index < PlantStage.sprout.index) {
      newStage = PlantStage.sprout;
    }

    final consistencyScore = _calculateConsistencyScore(habit, allLogs);
    const newMissDays = 0;
    final healthState = _deriveHealthState(newMissDays);

    habitsNotifier.updateHabit(
      habit.copyWith(
        currentStreak: newStreak,
        bestStreak: newBestStreak,
        plantStage: newStage,
        plantHealthState: healthState,
        consecutiveMissDays: newMissDays,
        consistencyScore30: consistencyScore,
      ),
    );
  }

  /// Skip today for a habit (uses skip budget).
  void skipToday(Habit habit) {
    if (habit.skipBudgetRemaining <= 0) return;

    final logsNotifier = ref.read(todayLogsProvider.notifier);
    final habitsNotifier = ref.read(activeHabitsProvider.notifier);

    final log = HabitLog(
      id: _uuid.v4(),
      habitId: habit.id,
      logDate: DateTime.now(),
      completedCount: 0,
      isSkipped: true,
      idempotencyKey:
          '${habit.id}_skip_${DateTime.now().toUtc().toIso8601String()}',
    );
    logsNotifier.addLog(log);

    habitsNotifier.updateHabit(
      habit.copyWith(
        skipBudgetRemaining: habit.skipBudgetRemaining - 1,
      ),
    );
  }

  /// Activate Life Happens mode (pauses garden for a period).
  void activateLifeHappens(Habit habit, {int pauseDays = 7}) {
    if (habit.lifeHappensUsedThisYear >= AppConstants.maxLifeHappensPerYear) {
      return;
    }

    final habitsNotifier = ref.read(activeHabitsProvider.notifier);
    habitsNotifier.updateHabit(
      habit.copyWith(
        lifeHappensUsedThisYear: habit.lifeHappensUsedThisYear + 1,
        lifeHappensPausedUntil: DateTime.now().add(Duration(days: pauseDays)),
      ),
    );
  }

  /// Complete a recovery quest — restores plant health.
  void completeRecoveryQuest(Habit habit) {
    final habitsNotifier = ref.read(activeHabitsProvider.notifier);

    final newMissDays = (habit.consecutiveMissDays - 1).clamp(0, 999);
    final healthState = _deriveHealthState(newMissDays);

    habitsNotifier.updateHabit(
      habit.copyWith(
        // plantHealth is computed from consecutiveMissDays — no manual set needed.
        consecutiveMissDays: newMissDays,
        plantHealthState: healthState,
      ),
    );
  }

  void createHabit({
    required String title,
    String description = '',
    String whyReason = '',
    HabitType type = HabitType.good,
    HabitFrequency frequency = HabitFrequency.daily,
    PlantType plantType = PlantType.oak,
    String? reminderTimeStart,
    List<int> activeDays = const [],
    String? timeSlot,
  }) {
    final habit = Habit(
      id: _uuid.v4(),
      userId: 'local_user',
      title: title,
      description: description,
      whyReason: whyReason,
      type: type,
      frequency: frequency,
      plantType: plantType,
      reminderTimeStart: reminderTimeStart ?? timeSlot,
      activeDays: activeDays,
      createdAt: DateTime.now(),
      ownerTimezone: TimezoneService.userTimezone,
      dayResetHour: TimezoneService.dayResetHour,
    );

    ref.read(activeHabitsProvider.notifier).addHabit(habit);

    // [Domain:Notification] STEP 3: Schedule reminder immediately after habit creation.
    if (habit.reminderTimeStart != null) {
      NotificationService.scheduleHabitReminder(habit);
    }
  }

  /// Update reminder time for an existing habit and reschedule notification.
  Future<void> updateHabitReminder(
      Habit habit, String? reminderTimeStart) async {
    final updated = habit.copyWith(reminderTimeStart: reminderTimeStart);
    ref.read(activeHabitsProvider.notifier).updateHabit(updated);

    if (reminderTimeStart != null) {
      await NotificationService.scheduleHabitReminder(updated);
    } else {
      await NotificationService.cancelHabitReminder(habit.id);
    }
  }

  // ─── Private Helpers ────────────────────────────────────────────────────────

  /// Calculate consistency score: % of days with completion in last 30 days.
  /// P0-2 FIX: Denominator is now frequency-aware — custom habits (Mon/Wed/Fri)
  /// only count their active days, not all 30 days in the window.
  int _calculateConsistencyScore(Habit habit, List<HabitLog> allLogs) {
    final now = DateTime.now().toUtc();
    final windowStart = now.subtract(
      const Duration(days: AppConstants.consistencyWindowDays),
    );

    final habitLogs = allLogs.where((log) =>
        log.habitId == habit.id &&
        log.logDate.toUtc().isAfter(windowStart) &&
        !log.isSkipped);

    // Count unique logical days with completions
    final uniqueDays = <String>{};
    for (final log in habitLogs) {
      uniqueDays.add(TimezoneService.logicalDateString(log.logDate.toUtc()));
    }

    // P0-2: Frequency-aware denominator
    final totalDaysInWindow = DateTime.now().difference(windowStart).inDays;
    final windowDays = _activeDaysInWindow(habit, totalDaysInWindow);
    return ((uniqueDays.length / windowDays) * 100).round().clamp(0, 100);
  }

  /// Count how many days in the window this habit was actually active.
  /// For daily habits: all days. For custom: only matching weekdays.
  int _activeDaysInWindow(Habit habit, int totalDays) {
    if (habit.frequency != HabitFrequency.custom || habit.activeDays.isEmpty) {
      return totalDays.clamp(1, AppConstants.consistencyWindowDays);
    }

    // Count weekdays in window that match habit.activeDays (1=Mon, 7=Sun)
    final now = DateTime.now();
    int count = 0;
    for (int i = 0; i < totalDays; i++) {
      final day = now.subtract(Duration(days: i));
      // DateTime.weekday: 1=Monday, 7=Sunday — matches our activeDays format
      if (habit.activeDays.contains(day.weekday)) {
        count++;
      }
    }
    return count.clamp(1, totalDays); // Never divide by zero
  }

  /// Derive PlantHealthState from consecutive miss days.
  /// Plants NEVER die — worst state is hibernating (recoverable).
  PlantHealthState _deriveHealthState(int consecutiveMissDays) {
    if (consecutiveMissDays >= AppConstants.missesToHibernating) {
      return PlantHealthState.hibernating;
    } else if (consecutiveMissDays >= AppConstants.missesToDormant) {
      return PlantHealthState.dormant;
    } else if (consecutiveMissDays >= AppConstants.missesToWilting) {
      return PlantHealthState.wilting;
    } else if (consecutiveMissDays >= AppConstants.missesToThirsty) {
      return PlantHealthState.thirsty;
    }
    return PlantHealthState.healthy;
  }
}
