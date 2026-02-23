class HumanDuration {
  /// Format a duration to format minutes:seconds
  static String formatDuration({int milliseconds = 0, int seconds = 0}) {
    Duration duration = Duration(milliseconds: milliseconds, seconds: seconds);

    final formattedMinutes = twoDigitsTime(duration.inMinutes.remainder(60));
    final formattedSeconds = twoDigitsTime(duration.inSeconds.remainder(60));

    return '$formattedMinutes:$formattedSeconds';
  }

  /// Receive a [int] and return it as a [String] with at least 2 digits (e.g. 1 -> '01')
  static String twoDigitsTime(int time) {
    return time.toString().padLeft(2, '0');
  }
}
