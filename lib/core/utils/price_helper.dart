class PriceHelper {
  PriceHelper._();

  /// Derives a deterministic, realistic unit price from a product ID
  /// because TheMealDB does not include pricing.
  static double priceFromId(String id) {
    final parsed = int.tryParse(id) ?? id.hashCode.abs();
    final cents = 299 + ((parsed * 37) % 1800);
    return double.parse((cents / 100).toStringAsFixed(2));
  }

  static String format(double price) => '\$${price.toStringAsFixed(2)}';
}
