// lib/enums/hoan_canh_gia_dinh_enum.dart

enum HoanCanhGiaDinh {
  binhThuong(
      'BinhThuong', 'Bình thường'), // Bình thường, không có yếu tố đặc biệt
  khoKhan(
      'KhoKhan', 'Khó khăn'), // Khó khăn (Ví dụ: thu nhập thấp, nhà ở tạm bợ)
  giaDinhChinhSach('GiaDinhChinhSach',
      'Gia đình chính sách'), // Gia đình chính sách (VD: Thương binh, liệt sĩ)
  giaDinhUuTien(
      'GiaDinhUuTien', 'Gia đình ưu tiên'), // Gia đình có công với cách mạng
  nanNhancChatDoc('NanNhancChatDoc',
      'Nạn nhân chất độc màu da cam'); // Nạn nhân chất độc da cam/dioxin

  final String value;
  final String dipsplayName;
  const HoanCanhGiaDinh(this.value, this.dipsplayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension HoanCanhGiaDinhExtension on String? {
  HoanCanhGiaDinh? toHoanCanhGiaDinh() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị String
      return HoanCanhGiaDinh.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
