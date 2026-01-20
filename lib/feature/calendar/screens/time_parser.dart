/// Parsed time information
class TimeInfo {
  final String time;
  final String period;
  final int hour;
  final int minute;

  const TimeInfo({
    required this.time,
    required this.period,
    required this.hour,
    required this.minute,
  });

  /// Format as "08:30 AM"
  String get formatted => '$time $period';

  /// Format time range with 1 hour duration
  String get formattedRange {
    final endHour = hour + 1;
    final endPeriod = endHour >= 12 ? 'PM' : 'AM';
    final displayEndHour = endHour > 12 ? endHour - 12 : (endHour == 0 ? 12 : endHour);
    final endTime = '${displayEndHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $endPeriod';
    return '$formatted - $endTime';
  }
}

/// Utility class for parsing time strings
class TimeParser {
  TimeParser._();

  /// Parse "HH:mm" format to TimeInfo
  static TimeInfo parse(String dueTime) {
    try {
      final parts = dueTime.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);

        final period = hour >= 12 ? 'PM' : 'AM';
        final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);

        return TimeInfo(
          time: '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}',
          period: period,
          hour: hour,
          minute: minute,
        );
      }
    } catch (_) {}

    return TimeInfo(time: dueTime, period: '', hour: 0, minute: 0);
  }
}
