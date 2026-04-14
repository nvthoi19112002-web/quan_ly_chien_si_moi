// Định nghĩa một Model cho cấu hình cột
import 'package:intl/intl.dart';

import '../../data/models/01_can_bo_model.dart';
import '../../data/models/06_dia_chi_model.dart';
import '../report_constants.dart';

class ReportColumn {
  final String title; // Tiêu đề hiển thị trong Excel
  final String fieldName; // Tên trường trong CanBoModel
  final Alignment? alignment; // Căn lề
  final double width; // Chiều rộng cột

  const ReportColumn({
    required this.title,
    required this.fieldName,
    this.alignment = Alignment.left,
    this.width = 15.0,
  });
}

// Cấu hình Alignment (dùng chung)
enum Alignment { left, center, right }

// Hàm trích xuất dữ liệu dựa trên fieldName
// (Đây là phần quan trọng nhất)
String getCanBoFieldValue(CanBoModel canBo, String fieldName) {
  // Logic trích xuất các trường đặc biệt
  if (fieldName == 'diaChiHienNay') {
    final diaChi = canBo.diaChiList.firstWhere(
      (d) => d.loaiDiaChi == 'HienNay',
      // ignore: cast_from_null_always_fails
      orElse: () => null as DiaChiModel,
    );
    return '${diaChi.thon ?? ''}, ${diaChi.xaName ?? ''}, ${diaChi.tinhName ?? ''}';
  }

  if (fieldName == 'tenDonVi') {
    return canBo.unit?.tenDonVi ?? 'N/A';
  }

  // Logic trích xuất các trường đơn giản hơn (ví dụ: dùng reflection nếu có,
  // nhưng an toàn nhất là dùng switch/case hoặc if/else nếu không muốn dùng reflection)
  switch (fieldName) {
    case 'hoTen':
      return canBo.hoTen;
    case 'ngaySinh':
      // Giả sử có trường ngày sinh
      return DateFormat('dd/MM/yyyy').format(canBo.ngaySinh);
    case 'ghiChu':
      return ''; // Trường ghi chú thường trống
    // Thêm các trường khác của CanBoModel vào đây
    default:
      return '';
  }
}

// BẢNG ÁNH XẠ CHÍNH (THAY THẾ reportType CŨ)
// Định nghĩa Cấu hình cho 2 trong 38 mẫu của bạn
final Map<ReportType, List<ReportColumn>> reportConfigs = {
  // MẪU 1: Con Ngoại Hôn
  ReportType.conNgoaiHon: [
    const ReportColumn(
        title: 'TT', fieldName: 'stt', alignment: Alignment.center, width: 6.0),
    const ReportColumn(title: 'HỌ VÀ TÊN', fieldName: 'hoTen', width: 25.0),
    const ReportColumn(
        title: 'CHỖ Ở HIỆN NAY', fieldName: 'diaChiHienNay', width: 35.0),
    const ReportColumn(
        title: 'HỌ VÀ TÊN MẸ', fieldName: 'hoTenMe', width: 20.0),
    const ReportColumn(title: 'GHI CHÚ', fieldName: 'ghiChu', width: 15.0),
  ],

  // MẪU 2: Ly Hôn
  ReportType.chaMeLyHon: [
    const ReportColumn(
        title: 'TT', fieldName: 'stt', alignment: Alignment.center, width: 6.0),
    const ReportColumn(title: 'HỌ VÀ TÊN', fieldName: 'hoTen', width: 25.0),
    const ReportColumn(title: 'ĐƠN VỊ', fieldName: 'tenDonVi', width: 20.0),
    const ReportColumn(
        title: 'CHỖ Ở HIỆN NAY', fieldName: 'diaChiHienNay', width: 35.0),
  ],

  // ... THÊM 36 MẪU KHÁC VÀO ĐÂY ...
};
