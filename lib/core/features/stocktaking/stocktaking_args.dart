import '../scan/scanned_item.dart';

class StocktakingArgs {
  final int warehouseId;
  final String tang;
  final String ke;
  final List<ScannedItem> items;

  const StocktakingArgs({
    required this.warehouseId,
    required this.tang,
    required this.ke,
    required this.items,
  });
}
