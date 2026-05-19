import 'dart:convert';

import 'package:habit_garden/core/services/prefs_service.dart';
import 'package:habit_garden/domain/entities/habit.dart';
import 'package:habit_garden/domain/entities/habit_log.dart';

class HabitRepository {
  HabitRepository._();

  static const _habitsKey = 'habits_data';
  static const _logsKey = 'habit_logs_data';

  static List<Habit> loadHabits() {
    final json = PrefsService.getString(_habitsKey);
    if (json == null || json.isEmpty) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => Habit.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveHabits(List<Habit> habits) async {
    final json = jsonEncode(habits.map((h) => h.toJson()).toList());
    await PrefsService.setString(_habitsKey, json);
  }

  static List<HabitLog> loadLogs() {
    final json = PrefsService.getString(_logsKey);
    if (json == null || json.isEmpty) return [];
    final list = jsonDecode(json) as List;
    return list
        .map((e) => HabitLog.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> saveLogs(List<HabitLog> logs) async {
    final json = jsonEncode(logs.map((l) => l.toJson()).toList());
    await PrefsService.setString(_logsKey, json);
  }
}
