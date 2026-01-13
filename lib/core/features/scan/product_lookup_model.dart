class ProductLookup {
  final int id;
  final String code;
  final String name;

  ProductLookup({required this.id, required this.code, required this.name});

  factory ProductLookup.fromJson(Map<String, dynamic> json) {
    return ProductLookup(
      id: json['id'],
      code: json['ma_Hang'],
      name: json['ten_Hang'],
    );
  }
}
