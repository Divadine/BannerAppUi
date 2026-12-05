class PriceItem {
  final String label;
  final int amount;

  const PriceItem({required this.label, required this.amount});
}

class BannerPrices {
  static int format(String f) => 200;
  static int size(String s) => 300;
  static int priority(String p) =>
      const {'Super Urgent': 300, 'Urgent': 150, 'Normal': 0}[p] ?? 0;
}