import 'inventory_api.dart';
import 'inventory_models.dart';

class InventoryRepository {
  InventoryRepository(this.api);

  final InventoryApi api;

  Future<List<InventoryData>> search({
    required String maHang,
    String maKho = '',
  }) async {
    try {
      final res = await api.searchEndDay(maHang: maHang, maKho: maKho);

      final List<InventoryData> list = res.data;

      return list;
    } catch (e) {
      return const [];
    }
  }
}
