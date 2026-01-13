import 'dart:convert';
import 'package:augges/core/api.dart';
import 'package:http/http.dart' as http;
import 'product_lookup_model.dart';

class ProductLookupService {
  static final _url = '$apiUrl/Product/Search';

  static Future<ProductLookup?> lookup(String code) async {
    final res = await http.post(
      Uri.parse(_url),
      headers: {'accept': '*/*', 'Content-Type': 'application/json'},
      body: jsonEncode({"search": code, "pageSize": 1}),
    );

    if (res.statusCode != 200) return null;

    final json = jsonDecode(res.body);
    final List data = json['data'] ?? [];

    if (data.isEmpty) return null;

    return ProductLookup.fromJson(data.first);
  }
}
