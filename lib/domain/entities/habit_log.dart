/// File: habit_log.dart | Purpose: Check-in record with offline/skip/reflection support | Layer: Domain | Domain: HabitLog | Deps: freezed, habit
library;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:habit_garden/domain/entities/habit.dart';

part 'habit_log.freezed.dart';
part 'habit_log.g.dart';

enum Mood { great, good, okay, bad }

/// [Domain:HabitLog] Log status for WAL-style crash-safe check-in.
enum LogStatus {
  /// Written to local queue, not yet committed.
  pending,
  /// Committed to local Isar DB.
  committed,
  /// Successfully synced to Supabase.
  synced,
}

@freezed
class HabitLog with _$HabitLog {
  const factory HabitLog({
    required String id,
    required String habitId,
    required DateTime logDate,
    @Default(0) int completedCount,
    @Default('') String note,
    Mood? mood,
    DateTime? completedAt,

    // ── Offline & Idempotency ─────────────────────────────────────────────────
    /// Unique key per user-intent action. Prevents duplicate commits on crash-retry.
    @Default('') String idempotencyKey,
    /// Where this log originated — used for "offline user wins" conflict resolution.
    @Default(LogSource.userDevice) LogSource source,
    /// WAL status — logs with [LogStatus.pending] are retried on next app open.
    @Default(LogStatus.committed) LogStatus status,

    // ── Skip / Life Happens ────────────────────────────────────────────────
    /// If true, this day was intentionally skipped (neutral — not miss, not done).
    @Default(false) bool isSkipped,
    /// If true, this log was created during Life Happens pause (excluded from miss count).
    @Default(false) bool isLifeHappensPaused,

    // ── Reflection (optional, post check-in) ─────────────────────────────────
    /// 1–5 star self-rating. Null means user skipped reflection.
    int? reflectionScore,
  }) = _HabitLog;

  factory HabitLog.fromJson(Map<String, dynamic> json) =>
      _$HabitLogFromJson(json);
}
