// lib/enums/chuc_vu_enum.dart

enum ChucVu {
  chienSi('ChienSi', 'Chiến sĩ', 'cs'), // Trưởng phòng
  at('at', 'Tiểu đội trưởng', 'at'), // Phó phòng
  bt('bt', 'Trung đội trưởng', 'bt'), // Trưởng đội/Đội trưởng
  ct('ct', 'Đại đội trưởng', 'ct'), // Phó đội
  pct('pct', 'Phó đại đội trưởng', 'pct'), // chiến sĩ (chức vụ chung)
  ctv('ctv', 'Chính trị viên', 'ctv'), // Chuyên viên
  ctvp('ctvp', 'Chính trị voiên phó', 'ctvp');

  final String value;
  final String displayName;
  final String shortName;
  const ChucVu(this.value, this.displayName, this.shortName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension ChucVuExtension on String? {
  ChucVu? toChucVu() {
    if (this == null) return null;
    try {
      return ChucVu.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
