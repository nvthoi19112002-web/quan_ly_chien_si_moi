enum TrinhDoVanHoa {
  khongBietChu('khong-chu', 'Không biết chữ/Không biết đọc, viết'),
  khongBietDoc('khong-doc', 'Không biết đọc'),
  khongBietViet('khong-viet', 'Không biết đọc'),
  lop1('lop-1', 'Lớp 1'),
  lop2('lop-2', 'Lớp 2'),
  lop3('lop-3', 'Lớp 3'),
  lop4('lop-4', 'Lớp 4'),
  lop5('lop-5', 'Lớp 5'), // Tương đương Tốt nghiệp Tiểu học
  lop6('lop-6', 'Lớp 6'),
  lop7('lop-7', 'Lớp 7'),
  lop8('lop-8', 'Lớp 8'),
  lop9('lop-9', 'Lớp 9'), // Tương đương Tốt nghiệp THCS (Cấp 2)
  lop10('lop-10', 'Lớp 10'),
  lop11('lop-11', 'Lớp 11'),
  lop12('lop-12', 'Lớp 12'), // Tương đương Tốt nghiệp THPT (Cấp 3)
  totNghiepCap1('tn-cap-1',
      'Tốt nghiệp Cấp 1'), // Đã được bao hàm bởi Lớp 5, nhưng giữ lại để rõ ràng
  totNghiepCap2('tn-cap-2', 'Tốt nghiệp Cấp 2'), // Đã được bao hàm bởi Lớp 9
  totNghiepCap3('tn-cap-3', 'Tốt nghiệp Cấp 3'), // Đã được bao hàm bởi Lớp 12
  caoDang('CaoDang', 'Cao Đẳng'),
  trungCap('TrungCap', 'Trung Cấp'),
  daiHoc('DaiHoc', 'Đại học');

  // Trường để lưu giá trị code (sử dụng để lưu vào database)
  final String value;
  // Trường để lưu tên hiển thị (sử dụng để hiển thị trên UI)
  final String displayName;

  const TrinhDoVanHoa(this.value, this.displayName);
}

// Extension giúp chuyển đổi từ String (giá trị trong DB) sang Enum
extension TrinhDoVanHoaExtension on String? {
  TrinhDoVanHoa? toTrinhDoVanHoa() {
    if (this == null || this!.isEmpty) return null;

    // Tìm kiếm trong tất cả các giá trị của Enum
    return TrinhDoVanHoa.values.firstWhere(
      (e) => e.value == this,
      orElse: () =>
          TrinhDoVanHoa.khongBietChu, // Giá trị mặc định nếu không tìm thấy
    );
  }
}
