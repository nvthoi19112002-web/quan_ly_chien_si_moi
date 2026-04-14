// lib/enums/dien_di_enum.dart

enum DienDi {
  duLich('DuLich', 'Du lịch'), // Du lịch
  baoLanh('BaoLanh', 'Bảo lãnh'),
  duHoc('DuHoc', 'Du học'), // Học tập/Nghiên cứu
  xuatKhauLaoDong(
      'XuatKhauLaoDong', 'Xuất khẩu lao động'), // Xuất khẩu lao động (XKLĐ)
  dinhCu('DinhCu', 'Định cư'), // Định cư
  vuotBien(
      'VuotBien', 'Vượt biên'), // Vượt biên (loại hình cần theo dõi chặt chẽ)
  khac('Khac', 'Khác'); // Mục đích khác

  final String value;
  final String displayName;
  const DienDi(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension DienDiExtension on String? {
  DienDi? toDienDi() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị String
      return DienDi.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return DienDi.khac; // Trả về 'Khác' nếu giá trị không được nhận dạng
    }
  }
}
