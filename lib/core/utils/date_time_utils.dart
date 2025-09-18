import 'package:flutter/material.dart';

/// A utility class for handling common date and time operations.
class DateTimeUtils {
  /// Converts a [DateTime] object to a UTC ISO 8601 string.
  /// Returns null if the input is null.
  static String? toIso8601String(DateTime? dateTime) {
    return dateTime?.toUtc().toIso8601String();
  }

  /// Parses an ISO 8601 string into a local [DateTime] object.
  /// Returns null if the input string is null or empty.
  static DateTime? fromIso8601String(String? isoString) {
    if (isoString == null || isoString.isEmpty) {
      return null;
    }
    return DateTime.parse(isoString).toLocal();
  }

  /// Returns the last day of the month for a given [DateTime].
  /// The time components (hour, minute, second, millisecond, microsecond)
  /// of the returned DateTime will be set to 23:59:59.999999.
  static DateTime getLastDayOfMonth(DateTime date) {
    // Get the first day of the next month
    final nextMonth = DateTime(date.year, date.month + 1);
    // Subtract one microsecond to get the last moment of the current month
    return nextMonth.subtract(const Duration(microseconds: 1));
  }

  /// Converts an integer (minutes since midnight) to a [TimeOfDay] object.
  /// Returns null if the input is null.
  static TimeOfDay? fromMinutesSinceMidnight(int? minutes) {
    if (minutes == null) {
      return null;
    }
    return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
  }

  /// Converts a [TimeOfDay] object to an integer (minutes since midnight).
  /// Returns null if the input is null.
  static int? toMinutesSinceMidnight(TimeOfDay? timeOfDay) {
    return timeOfDay != null ? timeOfDay.hour * 60 + timeOfDay.minute : null;
  }

  /// Returns the start and end DateTime for a given month and year string (YYYY-MM).
  /// The start date will be the first day of the month at 00:00:00.000.
  /// The end date will be the last day of the month at 23:59:59.999.
  static (DateTime, DateTime) getMonthDateRange(String monthYear) {
    final parts = monthYear.split('-');
    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);

    final startDate = DateTime.utc(year, month);
    final endDate = DateTime.utc(
      year,
      month + 1,
      0,
      23,
      59,
      59,
      999,
    ); // Last day of the month

    return (startDate, endDate);
  }

  /// Formats a [DateTime] object to a 'DD/MM/YYYY' string.
  /// Example: 01/01/2023
  static String toDDMMYYYY(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}';
  }

  /// Formats a [DateTime] object to a 'YYYY-MM-DD' string.
  /// Example: 2023-01-01
  static String toYYYYMMDD(DateTime dateTime) {
    return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
  }

  /// Formats a [TimeOfDay] object to a 'HH:mm' string (24-hour format).
  /// Example: 14:05
  static String toHHMM(TimeOfDay timeOfDay) {
    return '${timeOfDay.hour.toString().padLeft(2, '0')}:${timeOfDay.minute.toString().padLeft(2, '0')}';
  }

  /// Formats a [TimeOfDay] object to a 'hh:mm a' string (12-hour format).
  /// Example: 02:05 PM
  static String toHHMMA(TimeOfDay timeOfDay) {
    final hour = timeOfDay.hourOfPeriod == 0 ? 12 : timeOfDay.hourOfPeriod;
    final minute = timeOfDay.minute.toString().padLeft(2, '0');
    final period = timeOfDay.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  /// Formats a [DateTime] object to a 'DD/MM/YYYY HH:mm' string.
  /// Example: 01/01/2023 14:05
  static String toDDMMYYYYHHMM(DateTime dateTime) {
    final date = toDDMMYYYY(dateTime);
    final time = toHHMM(TimeOfDay.fromDateTime(dateTime));
    return '$date $time';
  }
}
