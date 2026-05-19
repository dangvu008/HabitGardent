import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_garden/app.dart';
import 'package:habit_garden/core/services/absence_tracker_service.dart';
import 'package:habit_garden/core/services/check_in_queue_service.dart';
import 'package:habit_garden/core/services/prefs_service.dart';
import 'package:habit_garden/core/services/storage_service.dart';
import 'package:habit_garden/core/services/notification_service.dart';
import 'package:habit_garden/core/services/timezone_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await PrefsService.initialize();
  await StorageService.initialize();
  await TimezoneService.initialize();
  await CheckInQueueService.initialize();
  await AbsenceTrackerService.initialize();
  await AbsenceTrackerService.recordAppOpen();
  await NotificationService.initialize();
  await NotificationService.requestPermission();

  runApp(
    const ProviderScope(
      child: HabitGardenApp(),
    ),
  );
}
