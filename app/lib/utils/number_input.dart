/// Parses a number typed by the user, accepting either `.` or the Spanish
/// decimal comma (`1,5`). Returns `null` for empty or non-numeric input, and
/// for input with more than one decimal separator (`1,5,0`, `1.5,0`).
///
/// Dot-grouped thousands (`1.000`, `10.000`, `-2.500`) also return `null`
/// (cycle #55): in Spanish that's ten thousand, not ten, so guessing either
/// way could save a target 1000× off. `0.125`, `12.34` and `1,000` (comma:
/// the decimal 1.0) are unambiguous and still parse.
///
/// Every numeric field's validator *and* its save path must use this, so the
/// two never disagree about what counts as a number.
double? parseDecimal(String input) {
  final text = input.trim();
  if (RegExp('[.,]').allMatches(text).length > 1) return null;
  if (_thousandsGrouping.hasMatch(text)) return null;
  return double.tryParse(text.replaceAll(',', '.'));
}

final _thousandsGrouping = RegExp(r'^-?[1-9]\d{0,2}(\.\d{3})+$');

/// Display counterpart of [parseDecimal]: whole numbers show no decimals,
/// anything else at most one decimal with the Spanish comma (`6.5` → `6,5`).
/// A trailing `,0` left by rounding is dropped (`1.04` → `1`).
String formatDecimal(double value) {
  var text = value.toStringAsFixed(1);
  if (text.endsWith('.0')) text = text.substring(0, text.length - 2);
  if (text == '-0') text = '0';
  return text.replaceAll('.', ',');
}
