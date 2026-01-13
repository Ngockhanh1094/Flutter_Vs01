import 'package:augges/core/features/scan/product_model.dart';
import 'product_api.dart';

class ProductService {
  Future<Product?> search(String code) async {
    final list = await searchProductApi(code);
    if (list.isEmpty) return null;
    return list.first;
  }
}
