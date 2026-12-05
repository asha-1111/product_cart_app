/// Formats a number as Bangladeshi Taka, e.g. ৳1500 or ৳200.50
String formatTaka(double value) {
  final text =
      value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(2);
  return '৳$text';
}
