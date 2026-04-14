// lib/enums/loai_vi_pham_enum.dart

enum LoaiViPham {
  hanhChinh('HanhChinh',
      'Vi phạm hành chính'), // Hành chính (vi phạm quy định, kỷ luật ngành)
  tngt('TNGT',
      'Tai nạn giao thông'), // Tai nạn Giao thông (thường dẫn đến xử lý hình sự hoặc hành chính)
  hinhSu('HinhSu', 'Vi phạm hình sự'); // Hình sự

  final String value;
  final String displayName;
  const LoaiViPham(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension LoaiViPhamExtension on String? {
  LoaiViPham? toLoaiViPham() {
    if (this == null) return null;
    try {
      return LoaiViPham.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
