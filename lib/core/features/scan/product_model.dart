class Product {
  final int id;
  final String maHang;
  final String tenHang;
  final String tenHangE;
  final String donViTinh;
  final double giaBl;
  final String maVach;

  Product({
    required this.id,
    required this.maHang,
    required this.tenHang,
    required this.tenHangE,
    required this.donViTinh,
    required this.giaBl,
    required this.maVach,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      maHang: json['ma_Hang'] ?? '',
      tenHang: json['ten_Hang'] ?? '',
      tenHangE: json['ten_HangE'] ?? '',
      donViTinh: json['don_Vi_Tinh'] ?? '',
      giaBl: (json['gia_BL'] as num?)?.toDouble() ?? 0.0,
      maVach: json['ma_Vach'] ?? '',
    );
  }
}
