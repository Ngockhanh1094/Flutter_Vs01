import 'dart:convert';
import 'package:augges/core/api.dart';
import 'package:http/http.dart' as http;
import 'inventory_models.dart';

class InventoryApi {
  static final String baseUrl = apiUrl;

  Future<ApiResponse> searchEndDay({
    required String maHang,
    String maKho = '',
  }) async {
    final uri = Uri.parse('$baseUrl/Report/EndDay');

    final res = await http.post(
      uri,
      headers: {'accept': '*/*', 'Content-Type': 'application/json'},
      body: jsonEncode({
        'ngay': DateTime.now().toIso8601String(),
        'ma_Kho': maKho,
        'ma_Hang': maHang,
      }),
    );

    if (res.statusCode != 200) {
      throw Exception('HTTP ${res.statusCode}');
    }

    final json = jsonDecode(res.body);
    return ApiResponse.fromJson(json);
  }
}
