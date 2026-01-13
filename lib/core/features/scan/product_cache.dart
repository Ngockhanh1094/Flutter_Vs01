import 'product_service.dart';

class ProductCache {
  ProductCache._();
  static final ProductCache instance = ProductCache._();

  final Map<String, String> _nameCache = {};
  final Map<String, Future<String>> _inflight = {};

  /// lấy tên hàng (cache RAM)
  Future<String> getName(String code) {
    if (_nameCache.containsKey(code)) {
      return Future.value(_nameCache[code]!);
    }

    if (_inflight.containsKey(code)) {
      return _inflight[code]!;
    }

    final future = _fetch(code);
    _inflight[code] = future;
    return future;
  }

  Future<String> _fetch(String code) async {
    try {
      final product = await ProductService().search(code);
      final name = product?.tenHang ?? code;
      _nameCache[code] = name;
      return name;
    } catch (_) {
      return code;
    } finally {
      _inflight.remove(code);
    }
  }

  void clear() {
    _nameCache.clear();
    _inflight.clear();
  }
}
