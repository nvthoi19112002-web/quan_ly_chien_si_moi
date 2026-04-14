// lib/enums/loai_suc_khoe_enum.dart

enum LoaiSucKhoe {
  loai1(1, 'Loại 1 (Rất tốt)'),
  loai2(2, 'Loại 2 (Tốt)'),
  loai3(3, 'Loại 3 (Khá)'),
  loai4(4, 'Loại 4 (Trung bình)'),
  loai5(5, 'Loại 5 (Yếu)'),
  loai6(6, 'Loại 6 (Rất yếu)');

  final int id;
  final String description; // Mô tả thân thiện với người dùng

  const LoaiSucKhoe(this.id, this.description);
}

// Extension để dễ dàng chuyển đổi từ int trong Realm sang Enum
extension LoaiSucKhoeExtension on int? {
  LoaiSucKhoe? toLoaiSucKhoe() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị ID (int)
      return LoaiSucKhoe.values.firstWhere((e) => e.id == this);
    } catch (e) {
      return null;
    }
  }
}
