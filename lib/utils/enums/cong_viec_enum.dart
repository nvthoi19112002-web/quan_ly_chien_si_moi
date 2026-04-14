// lib/enums/cong_viec_enum.dart

enum CongViec {
  nhaNuoc('NhaNuoc', 'Nhà nước'), // Công chức, viên chức, lực lượng vũ trang
  bien('Bien', 'Nghề biển'),
  kinhDoanh('KinhDoanh', 'Kinh doanh'), // Tự kinh doanh, chủ doanh nghiệp
  congNhan('CongNhan', 'Công nhân'), // Công nhân, lao động sản xuất
  nongLamNgu('NongLamNgu', 'Nông dân'), // Nông, Lâm, Ngư nghiệp
  hocSinhSinhVien(
      'HocSinhSinhVien', 'Học sinh, sinh viên'), // Học sinh, sinh viên
  triThucChuyenMon('TriThucChuyenMon',
      'Trí thức'), // Trí thức, chuyên gia, giáo viên, bác sĩ
  noiTro('NoiTro', 'Nội trợ'), // Nội trợ, thất nghiệp, không có việc làm
  khac('Khac', 'Khác'); // Khác/chưa xác định

  final String value;
  final String displayName;
  const CongViec(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension CongViecExtension on String? {
  CongViec? toCongViec() {
    if (this == null) return null;
    try {
      // Tìm Enum dựa trên giá trị String
      return CongViec.values.firstWhere((e) => e.value == this);
    } catch (e) {
      return CongViec.khac; // Trả về 'Khác' nếu giá trị không được nhận dạng
    }
  }
}
