class ApiResponse {
  final bool? success;
  final String? message;
  final List<InventoryData> data;

  ApiResponse({this.success, this.message, required this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'],
      message: json['message'],
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => InventoryData.fromJson(e))
          .toList(),
    );
  }
}

class InventoryData {
  final String maKho;
  final String tenKho;
  final String maHang;
  final String tenHang;
  final String moTa;
  final double soLuong;

  InventoryData({
    required this.maKho,
    required this.tenKho,
    required this.maHang,
    required this.tenHang,
    required this.moTa,
    required this.soLuong,
  });

  factory InventoryData.fromJson(Map<String, dynamic> json) {
    return InventoryData(
      maKho: json['ma_Kho'] ?? '',
      tenKho: json['ten_Kho'] ?? '',
      maHang: json['ma_Hang'] ?? '',
      tenHang: json['ten_Hang'] ?? '',
      moTa: json['mo_Ta'] ?? '',
      soLuong: (json['so_Luong'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
