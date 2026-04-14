enum DanTocVietNam {
  kinh('kinh', 'Kinh (Việt)'),
  tay('tay', 'Tày'),
  thai('thai', 'Thái'),
  muong('muong', 'Mường'),
  khmer('khmer', 'Khmer'),
  hoa('hoa', 'Hoa'),
  nung('nung', 'Nùng'),
  hmong('hmong', 'Mông'),
  dao('dao', 'Dao'),
  giaRai('gialai', 'Gia Rai'),
  ede('ede', 'Ê Đê'),
  baNa('bana', 'Ba Na'),
  xoDang('xodang', 'Xơ Đăng'),
  sanChay('sanchay', 'Sán Chay'),
  coHo('coho', 'Cơ Ho'),
  cham('cham', 'Chăm'),
  sanDiu('sandiu', 'Sán Dìu'),
  hre('hre', 'Hrê'),
  mnong('mnong', 'M’Nông'),
  raglai('raglai', 'Ra Glai'),
  xotieng('xotieng', 'Xo Tiêng'),
  chuRu('churu', 'Chu Ru'),
  lao('lao', 'Lào'),
  haNhi('hanhi', 'Hà Nhì'),
  puPeo('pupeo', 'Pu Péo'),
  laChi('lachi', 'La Chí'),
  laHa('laha', 'La Ha'),
  phuLa('phula', 'Phù Lá'),
  silai('silai', 'Si La'),
  coLao('colao', 'Cờ Lao'),
  boY('boy', 'Bố Y'),
  brVancok('brvancok', 'Brâu'),
  mang('mang', 'Mảng'),
  khang('khang', 'Kháng'),
  paThen('pathen', 'Pà Thẻn'),
  coTu('cotu', 'Cơ Tu'),
  giay('giay', 'Giáy'),
  coi('coi', 'Cống'),
  ngai('ngai', 'Ngái'),
  mbyo('mbyo', 'M’Byo'),
  brau('brau', 'Brâu'),
  oDu('odu', 'Ơ Đu'),
  roram('roram', 'Rơ Ram'),
  romam('romam', 'Rơ Măm'),
  lu('lu', 'Lự'),
  khoMu('khomu', 'Khơ Mú'),
  paCo('paco', 'Pa Cô'),
  taOi('taoi', 'Tà Ôi'),
  giang('giang', 'Gié-Triêng'),
  ma('ma', 'Mạ'),
  chut('chut', 'Chứt'),
  tho('tho', 'Thổ'),
  seda('seda', 'Seda'),
  danTocKhac('khac',
      'Dân tộc khác'); // Thêm tùy chọn này cho những trường hợp ngoại lệ

  // Trường để lưu giá trị code (sử dụng để lưu vào database)
  final String value;
  // Trường để lưu tên hiển thị (sử dụng để hiển thị trên UI)
  final String displayName;

  const DanTocVietNam(this.value, this.displayName);
}

// Extension giúp chuyển đổi từ String (giá trị trong DB) sang Enum
extension DanTocVietNamExtension on String? {
  DanTocVietNam? toDanTocVietNam() {
    if (this == null || this!.isEmpty) return null;

    return DanTocVietNam.values.firstWhere(
      (e) => e.value == this,
      orElse: () => DanTocVietNam.danTocKhac,
    );
  }
}
