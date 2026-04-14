// lib/enums/quan_he_enum.dart

enum QuanHe {
  toi('toi', 'Bản thân'),
  vo('Vo', 'Vợ'), // Vợ
  chong('Chong', 'Chồng'), // Chồng
  conTrai('ConTrai', 'Con trai'), // Con Trai
  conGai('ConGai', 'Con gái'), // Con Gái
  boDe('BoDe', 'Cha đẻ'), // Bố đẻ
  meDe('MeDe', 'Mẹ đẻ'), // Mẹ đẻ
  boNuoi('BoNuoi', 'Cha nuôi'), // Bố nuôi
  meNuoi('MeNuoi', 'Mẹ nuôi'), // Mẹ nuôi
  anh('Anh', 'Anh trai'), // Anh trai
  chi('Chi', 'Chị gái'), // Chị gái
  emTrai('EmTrai', 'Em trai'), // Em trai
  emGai('EmGai', 'Em gái'); // Em gái

  final String value;
  final String displayName;
  const QuanHe(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension QuanHeExtension on String? {
  QuanHe? toQuanHe() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị String
      return QuanHe.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return null;
    }
  }
}
