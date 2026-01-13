class SlKkItemDto {
  final String sngay; // yyyyMMdd
  final String insertTime; // ISO
  final int idKho;
  final String tang;
  final String ke;
  final String maHang;
  final int soLuong;
  final String ghiChu;

  SlKkItemDto({
    required this.sngay,
    required this.insertTime,
    required this.idKho,
    required this.tang,
    required this.ke,
    required this.maHang,
    required this.soLuong,
    required this.ghiChu,
  });

  Map<String, dynamic> toJson() => {
    // 🔥 map đúng key backend
    "sngay": sngay,
    "insertTime": insertTime,
    "iD_Kho": idKho,
    "tang": tang,
    "ke": ke,
    "ma_Hang": maHang,
    "so_Luong": soLuong,
    "ghi_Chu": ghiChu,
  };
}

class SlKkBulkPayload {
  final List<SlKkItemDto> items;

  SlKkBulkPayload({required this.items});

  Map<String, dynamic> toJson() => {
    "items": items.map((e) => e.toJson()).toList(),
  };
}
