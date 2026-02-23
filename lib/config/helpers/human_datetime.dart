import 'package:yes_no_app/config/helpers/human_duration.dart';

/// Type of clock, established between twelve (12) and twentyFour (24).
/// Use this enumeration for localization and formatting hours.
enum HourClockType {
  /// 12-hour time.
  twelve,

  /// 24-hour time.
  twentyFour,
}

/// Medidiem type for 12-hour clock.
/// Please note that names are in latin.
/// A reference for names meaning are on https://en.wikipedia.org/wiki/12-hour_clock).
enum TwelveHourMeridiemType {
  /// Equivalent to A.M. ("ante mediriem", "before midday")
  anteMeridiem,

  /// Equivalent to P.M. ("post meridiem", "after midday")
  postMeridiem,
}

class HumanDateTime {
  /// Format a timedate to a 24-hour or 12-hour time.
  static String formatHourMinute(
    DateTime dateTime, [
    HourClockType hourClock = HourClockType.twelve,
  ]) {
    // Set minute.
    final String minutes = HumanDuration.twoDigitsTime(dateTime.minute);

    // If time format (HourClockType) is 12-hour,
    // format hour to format '%I:%M %p' (e.g. 2:00 PM).
    if (hourClock == HourClockType.twelve) {// Get meridiem
      final hourMeridiem = getTwelveHourMeridiemTypeByHour(dateTime.hour);

      // Get formatted hour
      final formattedHour = HumanDuration.twoDigitsTime(formatTwelveHour(dateTime.hour));
      // Get formatted mediriem
      final formattedHourMediriem =
          hourMeridiem == TwelveHourMeridiemType.anteMeridiem ? 'AM' : 'PM';

      // Return hour.
      return '$formattedHour:$minutes $formattedHourMediriem';
    }

    // Else, return hour with format %H:%m (e.g. 14:00).
    return '${HumanDuration.twoDigitsTime(dateTime.hour)}:$minutes';
  }

  /// Format a 12-hour hour from a 24-hour hour.
  static int formatTwelveHour(int twentyFourHour) {
    final hourMeridiem = getTwelveHourMeridiemTypeByHour(twentyFourHour);
    if (hourMeridiem == TwelveHourMeridiemType.anteMeridiem) {
      return twentyFourHour;
    }

    return twentyFourHour % 12;
  }

  /// Get the [TwelveHourMeridiemType] of a twentyFourHour.
  static TwelveHourMeridiemType getTwelveHourMeridiemTypeByHour(
    int twentyFourHour,
  ) {
    // Return A.M. if condition accomplishes.
    if (twentyFourHour <= 12) {
      return TwelveHourMeridiemType.anteMeridiem;
    }

    // Return P.M. if condition doesn't accomplishes.
    return TwelveHourMeridiemType.postMeridiem;
  }
}
