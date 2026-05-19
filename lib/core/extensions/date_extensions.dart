import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  /// Check if this date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if this date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Format as "Mon, Jan 1"
  String get shortFormat => DateFormat('EEE, MMM d').format(this);

  /// Format as "January 1, 2024"
  String get longFormat => DateFormat('MMMM d, y').format(this);

  /// Format as "2024-01-01"
  String get isoDate => DateFormat('yyyy-MM-dd').format(this);

  /// Get start of day (midnight)
  DateTime get startOfDay => DateTime(year, month, day);

  /// Get end of day (23:59:59)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59);

  /// Days since this date
  int get daysSince => DateTime.now().difference(this).inDays;
}
