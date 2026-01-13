import 'dart:convert';
import 'package:augges/core/api.dart';
import 'package:http/http.dart' as http;

import 'product_model.dart';

/// ================= CONFIG =================

final String _baseUrl = apiUrl;

/// ================= API =================

Future<List<Product>> searchProductApi(String keyword) async {
  final uri = Uri.parse('$_baseUrl/Product/Search');

  final response = await http.post(
    uri,
    headers: {'accept': '*/*', 'Content-Type': 'application/json'},
    body: jsonEncode({
      'search': keyword,
      'pageSize': 30, // lấy tối đa
    }),
  );

  if (response.statusCode != 200) {
    throw Exception('Search product failed: ${response.statusCode}');
  }

  final json = jsonDecode(response.body);

  final List list = json['data'] ?? [];

  return list.map((e) => Product.fromJson(e)).toList();
}
