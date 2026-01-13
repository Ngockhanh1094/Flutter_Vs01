import 'dart:convert';
import 'package:augges/core/api.dart';
import 'package:http/http.dart' as http;
import '../../database/app_database.dart';

class StocktakingService {
  final String baseUrl = apiUrl;

  Future<void> bulkInsert({
    required StocktakingSession session,
    required List<StocktakingItem> items,
  }) async {
    final body = {
      "items": items.map((e) {
        return {
          "sngay": formatSngay(session.createdAt),
          "insertTime": DateTime.now().toIso8601String(),
          "iD_Kho": session.warehouseId,
          "tang": session.tang,
          "ke": session.ke,
          "ma_Hang": e.maHang,
          "so_Luong": e.soLuong,
          "ghi_Chu": "",
        };
      }).toList(),
    };

    final res = await http.post(
      Uri.parse('$baseUrl/SlKk/BulkInsert'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (res.statusCode != 200) {
      throw Exception('Gửi kiểm kê thất bại');
    }
  }
}

String formatSngay(DateTime date) {
  final yy = date.year % 100; // 26
  final mm = date.month.toString().padLeft(2, '0'); // 01
  final dd = date.day.toString().padLeft(2, '0'); // 03
  return '${yy.toString().padLeft(2, '0')}$mm$dd';
}
