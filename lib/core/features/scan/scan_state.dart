import 'scanned_item.dart';

class ScanState {
  final Map<String, ScannedItem> items;

  const ScanState({required this.items});

  int get totalQty => items.values.fold(0, (s, e) => s + e.quantity);
}
