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
}
