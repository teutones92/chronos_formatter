enum DateOrder {
  dmy, // Day / Month / Year (04/09/2025)
  mdy, // Month / Day / Year (09/04/2025)
  ymd, // Year / Month / Day (2025/09/04)
}

class ChronosFormatter {
  /// Formats a [DateTime] into a string with flexible options.
  ///
  /// - [symbol]: separator for the date (default '/')
  /// - [withHours]: include hours and minutes
  /// - [timeSymbol]: separator for the time (default ':')
  /// - [withSeconds]: include seconds
  /// - [padDay], [padMonth]: add leading zeros (e.g. 09 instead of 9)
  /// - [padYear]: use 2-digit year if true, full year if false
  /// - [is12HSystem]: use 12-hour format with AM/PM
  /// - [showDate]: include the date portion
  /// - [order]: define date order (DMY, MDY, YMD)
  ///
  /// Throws [ArgumentError] if both [showDate] and [withHours] are false.
  static String format(
    DateTime date, {
    String? symbol,
    bool withHours = false,
    String? timeSymbol,
    bool withSeconds = false,
    bool padDay = true,
    bool padMonth = true,
    bool padYear = false,
    bool is12HSystem = false,
    bool showDate = true,
    DateOrder order = DateOrder.dmy,
  }) {
    // Build day string with optional leading zero
    final String day = padDay && date.day < 10 ? '0${date.day}' : '${date.day}';

    // Build month string with optional leading zero
    final String month = padMonth && date.month < 10
        ? '0${date.month}'
        : '${date.month}';

    // Build year string (2 digits or full year)
    final String year = padYear
        ? date.year.toString().substring(2) // -> 25
        : date.year.toString(); // -> 2025

    // Build formatted date string based on order
    String formattedDate;
    switch (order) {
      case DateOrder.dmy:
        formattedDate = '$day${symbol ?? '/'}$month${symbol ?? '/'}$year';
        break;
      case DateOrder.mdy:
        formattedDate = '$month${symbol ?? '/'}$day${symbol ?? '/'}$year';
        break;
      case DateOrder.ymd:
        formattedDate = '$year${symbol ?? '/'}$month${symbol ?? '/'}$day';
        break;
    }

    // Build hour string depending on 12H/24H system
    final String hour = is12HSystem
        ? (date.hour == 0
              ? '12'
              : date.hour > 12
              ? '${date.hour - 12}'
              : '${date.hour}')
        : (date.hour < 10 ? '0${date.hour}' : '${date.hour}');

    // Build minute and second with optional leading zero
    final String minute = date.minute < 10
        ? '0${date.minute}'
        : '${date.minute}';
    final String second = date.second < 10
        ? '0${date.second}'
        : '${date.second}';

    // Append AM/PM if 12-hour system
    final String amPm = is12HSystem ? (date.hour >= 12 ? ' PM' : ' AM') : '';

    // Build time string
    final String formattedTime = withHours
        ? '$hour${timeSymbol ?? ':'}$minute${withSeconds ? '${timeSymbol ?? ':'}$second' : ''}$amPm'
        : '';

    // Validation: at least one (date or time) must be included
    if (!showDate && !withHours) {
      throw ArgumentError(
        'ChronosFormatter.format requires showDate or withHours to be true',
      );
    }

    // Return based on the chosen flags
    if (showDate && withHours) {
      return '$formattedDate $formattedTime';
    } else if (showDate) {
      return formattedDate;
    } else {
      return formattedTime;
    }
  }
}
