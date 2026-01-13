import 'inventory_models.dart';

enum InventoryFilter { all, conHang, sapHet, hetHang }

class InventoryState {
  final bool loading;
  final List<InventoryData> items;
  final InventoryFilter filter;
  final String? error;

  const InventoryState({
    this.loading = false,
    this.items = const [],
    this.filter = InventoryFilter.all,
    this.error,
  });

  InventoryState copyWith({
    bool? loading,
    List<InventoryData>? items,
    InventoryFilter? filter,
    String? error,
  }) {
    return InventoryState(
      loading: loading ?? this.loading,
      items: items ?? this.items,
      filter: filter ?? this.filter,
      error: error,
    );
  }
}
