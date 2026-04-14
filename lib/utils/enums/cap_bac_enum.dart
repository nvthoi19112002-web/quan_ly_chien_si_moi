// lib/enums/cap_bac_enum.dart

enum CapBac {
  binhNhi('BinhNhi', 'Binh nhì'), // Binh Nhì
  binhNhat('BinhNhat', 'Binh nhất'), // Binh Nhất
  haSi('HaSi', 'Hạ sĩ'), // Hạ Sĩ
  trungSi('TrungSi', 'Trung sĩ'), // Trung Sĩ
  thuongSi('ThuongSi', 'Thượng sĩ'), // Thượng Sĩ
  thieuUy('ThieuUy', 'Thiếu uý'), // Thiếu Úy
  trungUy('TrungUy', 'Trung uý'), // Trung Úy
  thuongUy('ThuongUy', 'Thượng uý'), // Thượng Úy
  daiUy('DaiUy', 'Đại uý'), // Đại Úy
  thieuTa('ThieuTa', 'Thiếu tá'), // Thiếu Tá
  trungTa('TrungTa', 'Trung tá'), // Trung Tá
  thuongTa('ThuongTa', 'Thượng tá'), // Thượng Tá
  daiTa('DaiTa', 'Đại tá'); // Đại Tá

  final String value;
  final String displayName; // <--- Tên hiển thị trên UI
  const CapBac(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension CapBacExtension on String? {
  CapBac? toCapBac() {
    if (this == null) return null;
    try {
      return CapBac.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
