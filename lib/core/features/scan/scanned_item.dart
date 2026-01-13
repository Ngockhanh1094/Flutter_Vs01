class ScannedItem {
  final String code;
  final String name;
  final int quantity;

  const ScannedItem({
    required this.code,
    required this.name,
    required this.quantity,
  });

  ScannedItem copyWith({String? name, int? quantity}) {
    return ScannedItem(
      code: code,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
    );
  }
}
