// lib/utils/filter_constants.dart

/// File chứa các danh sách giá trị cố định (lookup values) cho Dropdown lọc
/// Đây là các giá trị được lấy từ các trường (fields) của 15 models.

class FilterConstants {
  // ==========================================================
  // I. THUỘC TÍNH CƠ BẢN (Từ CanBoModel)
  // ==========================================================

  static const List<String> gioiTinhOptions = [
    'Nam',
    'Nữ',
  ];

  static const List<String> danTocOptions = [
    'Kinh',
    'Tày',
    'Thái',
    'Mường',
    'Khác',
  ];

  static const List<String> tonGiaoOptions = [
    'Không',
    'Phật Giáo',
    'Thiên Chúa Giáo',
    'Công Giáo',
    'Khác',
  ];

  // ==========================================================
  // II. THUỘC TÍNH QUÂN SỰ (Từ CanBoModel/Model Chức vụ)
  // ==========================================================

  static const List<String> capBacOptions = [
    'Binh Nhất',
    'Hạ Sĩ',
    'Trung Sĩ',
    'Thượng Sĩ',
    'Thiếu Úy',
    'Trung Úy',
    'Đại Úy',
    'Thiếu Tá',
    'Trung Tá',
    'Thượng Tá',
  ];

  static const List<String> chucVuOptions = [
    'Chiến Sĩ',
    'Tiểu Đội Trưởng',
    'Trung Đội Trưởng',
    'Chính Trị Viên',
    'Đại Đội Trưởng',
    'Khác',
  ];

  static const List<String> trinhDoHocVanOptions = [
    'Tiểu học',
    'THCS',
    'THPT',
    'Cao đẳng',
    'Đại học',
    'Thạc sĩ',
  ];

  // ==========================================================
  // III. THUỘC TÍNH ĐẢNG/ĐOÀN/TỔ CHỨC
  // ==========================================================

  static const List<String> dangVienOptions = [
    'Đảng viên chính thức',
    'Đảng viên dự bị',
    'Không phải Đảng viên',
  ];

  static const List<String> doanVienOptions = [
    'Đoàn viên',
    'Không phải Đoàn viên',
  ];

  // ==========================================================
  // IV. CÁC ĐẶC ĐIỂM XÃ HỘI KHÁC (Tùy theo 15 models của bạn)
  // ==========================================================

  static const List<String> uuTienGiaDinhOptions = [
    'Liệt sĩ',
    'Thương binh',
    'Bệnh binh',
    'Gia đình có công',
  ];

  // Dùng cho trường 'Trạng thái hôn nhân' của Cha Mẹ
  static const List<String> tinhTrangHonNhanChaMeOptions = [
    'Kết hôn',
    'Ly hôn',
    'Mất',
  ];
}
