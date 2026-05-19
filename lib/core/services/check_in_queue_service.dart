/// File: check_in_queue_service.dart | Purpose: WAL-style pending check-in queue for crash-safe logging | Layer: Core/Service | Domain: HabitLog | Deps: StorageService, AppConstants
library;

import 'dart:convert';

import 'package:habit_garden/core/constants/app_constants.dart';
import 'package:habit_garden/core/services/storage_service.dart';

/// [Domain:CheckIn] P0 — Write-Ahead Log (WAL) for crash-safe check-ins.
///
/// PROBLEM: If the user taps "Done" and the app crashes before Isar
/// commits the HabitLog, the check-in is lost. The user sees the habit as
/// incomplete and either double-taps (duplicate) or gives up ("app is broken").
///
/// SOLUTION: Write the intent to a persistent queue FIRST.
/// On next app startup, drain the queue and apply any uncommitted logs.
///
/// [STEP 1] Enqueue → [STEP 2] Commit to Isar → [STEP 3] Dequeue
class CheckInQueueService {
  CheckInQueueService._();

  // In-memory cache of pending IDs (idempotency keys).
  static final Set<String> _pendingKeys = {};

  /// [Domain:CheckIn] STEP 1: Load queue from persistent storage on startup.
  static Future<void> initialize() async {
    final raw =
        await StorageService.read(AppConstants.keyPendingCheckInQueue);
    if (raw == null || raw.isEmpty) return;
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      _pendingKeys
        ..clear()
        ..addAll(decoded.cast<String>());
    } catch (_) {
      // Corrupted queue — reset safely.
      await StorageService.write(
          AppConstants.keyPendingCheckInQueue, '[]');
    }
  }

  /// [Domain:CheckIn] STEP 2: Add an intent to the queue before Isar write.
  /// Returns the idempotency key to attach to the HabitLog.
  static Future<String> enqueue(String idempotencyKey) async {
    _pendingKeys.add(idempotencyKey);
    await _persist();
    return idempotencyKey;
  }

  /// [Domain:CheckIn] STEP 3: Remove from queue after successful Isar commit.
  static Future<void> dequeue(String idempotencyKey) async {
    _pendingKeys.remove(idempotencyKey);
    await _persist();
  }

  /// Returns all keys that were never dequeued (app crashed before commit).
  static List<String> get pendingKeys => List.unmodifiable(_pendingKeys);

  static bool hasPending() => _pendingKeys.isNotEmpty;

  static Future<void> _persist() async {
    await StorageService.write(
      AppConstants.keyPendingCheckInQueue,
      jsonEncode(_pendingKeys.toList()),
    );
  }
}
