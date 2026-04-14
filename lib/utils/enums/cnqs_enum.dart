// lib/enums/cnqs_enum.dart

enum Cnqs {
  boBinh('BB', 'Bộ binh'), // Sơ cấp
  bcht('BCHT', 'Binh chủng hợp thành'), // Trung cấp
  sqct('SQCT', 'Sĩ quan chính trị'); // Cao đẳng

  final String value;
  final String displayName;
  const Cnqs(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension CnqsExtension on String? {
  Cnqs? toCnqs() {
    if (this == null) return null;
    try {
      return Cnqs.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
