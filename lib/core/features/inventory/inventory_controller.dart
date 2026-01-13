import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'inventory_api.dart';
import 'inventory_repository.dart';
import 'inventory_state.dart';
import 'inventory_models.dart';

final inventoryApiProvider = Provider<InventoryApi>((ref) => InventoryApi());

final inventoryRepositoryProvider = Provider<InventoryRepository>(
  (ref) => InventoryRepository(ref.read(inventoryApiProvider)),
);

final inventoryControllerProvider =
    NotifierProvider<InventoryController, InventoryState>(
      InventoryController.new,
    );

class InventoryController extends Notifier<InventoryState> {
  late final InventoryRepository _repo;

  @override
  InventoryState build() {
    _repo = ref.read(inventoryRepositoryProvider);
    return const InventoryState();
  }

  Future<void> search(String maHang) async {
    final keyword = maHang.trim();

    if (keyword.isEmpty) {
      // 🔥 CLEAR STATE KHI Ô SEARCH RỖNG
      state = state.copyWith(loading: false, items: [], error: null);
      return;
    }

    state = state.copyWith(loading: true, error: null);

    try {
      final data = await _repo.search(maHang: keyword);
      state = state.copyWith(loading: false, items: data);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  void setFilter(InventoryFilter filter) {
    state = state.copyWith(filter: filter);
  }

  List<InventoryData> get filteredItems {
    switch (state.filter) {
      case InventoryFilter.conHang:
        return state.items.where((e) => e.soLuong > 5).toList();
      case InventoryFilter.sapHet:
        return state.items
            .where((e) => e.soLuong > 0 && e.soLuong <= 5)
            .toList();
      case InventoryFilter.hetHang:
        return state.items.where((e) => e.soLuong == 0).toList();
      case InventoryFilter.all:
      // ignore: unreachable_switch_default
      default:
        return state.items;
    }
  }
}
