import 'package:augges/core/features/scan/scanned_item.dart';

class StocktakingState {
  final int warehouseId;
  final String tang;
  final String ke;
  final List<ScannedItem> items;
  final bool submitting;

  const StocktakingState({
    required this.warehouseId,
    required this.tang,
    required this.ke,
    required this.items,
    this.submitting = false,
  });

  StocktakingState copyWith({List<ScannedItem>? items, bool? submitting}) {
    return StocktakingState(
      warehouseId: warehouseId,
      tang: tang,
      ke: ke,
      items: items ?? this.items,
      submitting: submitting ?? this.submitting,
    );
  }
}
