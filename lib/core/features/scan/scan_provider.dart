import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'scanned_item.dart';

final scanProvider = StateNotifierProvider<ScanNotifier, List<ScannedItem>>(
  (ref) => ScanNotifier(),
);

class ScanNotifier extends StateNotifier<List<ScannedItem>> {
  ScanNotifier() : super(const []);

  /// scan tức thì – KHÔNG await
  void scanFast(String code) {
    final index = state.indexWhere((e) => e.code == code);

    if (index >= 0) {
      final item = state[index];
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == index)
            item.copyWith(quantity: item.quantity + 1)
          else
            state[i],
      ];
    } else {
      state = [
        ...state,
        ScannedItem(
          code: code,
          name: code, // placeholder
          quantity: 1,
        ),
      ];
    }
  }

  /// cập nhật tên hàng sau khi API trả về
  void updateName(String code, String name) {
    final index = state.indexWhere((e) => e.code == code);
    if (index < 0) return;

    final item = state[index];
    if (item.name != item.code) return;

    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index) item.copyWith(name: name) else state[i],
    ];
  }

  void clear() => state = const [];
}
