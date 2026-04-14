// lib/enums/hinh_thuc_xu_ly_enum.dart

enum HinhThucXuLy {
  phatTien('PhatTien',
      'Phạt tiền'), // Phạt tiền (bao gồm cảnh cáo, khiển trách, giáng cấp/chức)
  anTreo('AnTreo', 'Án treo'), // Án treo
  tuGiam('TuGiam', 'Tù giam'), // Tù giam
  chuaXuLy('ChuaXuLy', 'Chưa xử lý'); // Chưa xử lý (đang điều tra/xem xét)

  final String value;
  final String displayName;
  const HinhThucXuLy(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension HinhThucXuLyExtension on String? {
  HinhThucXuLy? toHinhThucXuLy() {
    if (this == null) return null;
    try {
      return HinhThucXuLy.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
