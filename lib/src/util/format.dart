/// Formats [value] with thousands separators, e.g. `12345` → `12,345`.
///
/// Used as the default formatter by points and leaderboard widgets. Pass your
/// own formatter to those widgets for locale-aware formatting.
String formatGroupedDigits(int value, {String separator = ','}) {
  final sign = value < 0 ? '-' : '';
  final digits = value.abs().toString();
  final buffer = StringBuffer(sign);
  for (var i = 0; i < digits.length; i++) {
    buffer.write(digits[i]);
    final remaining = digits.length - 1 - i;
    if (remaining > 0 && remaining % 3 == 0) buffer.write(separator);
  }
  return buffer.toString();
}

/// Formats [dateTime] as `2026/7/2 14:05`.
///
/// Deliberately locale-free so the package has zero dependencies. Pass a
/// custom `dateFormatter` to widgets that display dates for localization.
String formatShortDateTime(DateTime dateTime) {
  final minute = dateTime.minute.toString().padLeft(2, '0');
  return '${dateTime.year}/${dateTime.month}/${dateTime.day} '
      '${dateTime.hour}:$minute';
}
