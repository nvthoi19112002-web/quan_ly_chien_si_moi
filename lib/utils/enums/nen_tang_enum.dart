// lib/enums/nen_tang_enum.dart

enum NenTang {
  facebook('Facebook', 'Facebook'),
  zalo('Zalo', 'Zalo'),
  tiktok('TikTok', 'TikTok'),
  telegram('Telegram', 'Telegram'),
  youtube('Youtube', 'Youtube'),
  khac('Khac', 'Khác'); // Khác (dành cho các nền tảng ít phổ biến)

  final String value;
  final String displayName;
  const NenTang(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension NenTangExtension on String? {
  NenTang? toNenTang() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị String
      return NenTang.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return NenTang.khac; // Trả về 'Khác' nếu giá trị không được nhận dạng
    }
  }
}
