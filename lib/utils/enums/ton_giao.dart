enum TonGiaoVietNam {
  khong('khong', 'Không tôn giáo'),
  phatGiao('phat-giao', 'Phật giáo'),
  congGiao('cong-giao', 'Công giáo (Thiên Chúa giáo)'),
  tinLanh('tin-lanh', 'Tin lành'),
  caoDai('cao-dai', 'Cao Đài'),
  hoaHao('hoa-hao', 'Phật giáo Hòa Hảo'),
  hoiGiao('hoi-giao', 'Hồi giáo'),
  anGiao('an-giao', 'Ấn giáo (Hindu)'),
  bahai('bahai', 'Baha’i'),
  tonGiaoKhac('khac', 'Tôn giáo khác');

  // Trường để lưu giá trị code (sử dụng để lưu vào database)
  final String value;
  // Trường để lưu tên hiển thị (sử dụng để hiển thị trên UI)
  final String displayName;

  const TonGiaoVietNam(this.value, this.displayName);
}

// Extension giúp chuyển đổi từ String (giá trị trong DB) sang Enum
extension TonGiaoVietNamExtension on String? {
  TonGiaoVietNam? toTonGiaoVietNam() {
    if (this == null || this!.isEmpty) return null;

    return TonGiaoVietNam.values.firstWhere(
      (e) => e.value == this,
      orElse: () => TonGiaoVietNam.tonGiaoKhac,
    );
  }
}
