// lib/features/report/application/report_excel_generator.dart

import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';


import '../../../data/models/01_can_bo_model.dart';
import '../../../data/models/02_unit_model.dart';
import '../../../utils/enums/address_type_enum.dart';
import '../../../utils/enums/dan_toc.dart';
import '../../../utils/enums/dien_di_enum.dart';
import '../../../utils/enums/hinh_thuc_xu_ly_enum.dart';
import '../../../utils/enums/loai_vi_pham_enum.dart';
import '../../../utils/enums/nen_tang_enum.dart';
import '../../../utils/enums/quan_he_enum.dart';
import '../../../utils/enums/ton_giao.dart';
import '../../../utils/enums/trinh_do_van_hoa_enum.dart';
import '../../../utils/report_constants.dart';
import '../../address_info/presentation/widgets/address_lookup_widget.dart';
// 🌟 Giả định ReportType được import từ đây

// Định nghĩa kiểu dữ liệu trả về cho hàm tạo nội dung báo cáo
class ReportContent {
  final List<String> header;
  final List<List<CellValue>> rows;

  ReportContent({required this.header, required this.rows});
}

// -------------------------------------------------------------------
// I. CÁC HÀM XỬ LÝ DỮ LIỆU CỤ THỂ CHO TỪNG MẪU BÁO CÁO
// -------------------------------------------------------------------

/// Hàm trợ giúp lấy địa chỉ hiện nay
String _getDiaChiHienNay(CanBoModel canBo) {
  return canBo.diaChiList.isNotEmpty
      ? canBo.diaChiList
              .where((d) => d.loaiDiaChi == AddressType.choOHienNay.value)
              .map((d) =>
                  '${d.thon ?? ''}, ${d.xaName ?? ''}, ${d.tinhName ?? ''}')
              .firstOrNull ??
          'N/A'
      : 'N/A';
}

/// Hàm trợ giúp tạo Row data mặc định (Chỉ TT, Họ tên, CCCD)
ReportContent generateDefaultContent(List<CanBoModel> filteredCanBoList) {
  // HEADER CHUNG
  final List<String> header = ['TT', 'HỌ VÀ TÊN', 'SỐ CCCD', 'GHI CHÚ'];
  final List<List<CellValue>> rows = [];

  for (int i = 0; i < filteredCanBoList.length; i++) {
    final canBo = filteredCanBoList[i];
    rows.add([
      IntCellValue(i + 1),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.canBoCode), // Hoặc canBo.canBoCode
      TextCellValue(''),
    ]);
  }
  return ReportContent(header: header, rows: rows);
}

// --- MẪU 01 - 02 (ĐÃ CÓ) ---

/// Logic tạo nội dung cho Mẫu 01: Con ngoại hôn
ReportContent generateMau01ConNgoaiHon(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN MẸ',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  for (int i = 0; i < filteredCanBoList.length; i++) {
    final canBo = filteredCanBoList[i];
    const tenMe = 'N/A (Cần truy xuất)';
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(i + 1),
      TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath}'),
      TextCellValue(diaChi),
      TextCellValue(tenMe),
      TextCellValue(''),
    ]);
  }
  return ReportContent(header: header, rows: rows);
}

/// Logic tạo nội dung cho Mẫu 02: Cha mẹ ly hôn
ReportContent generateMau02ChaMeLyHon(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  for (int i = 0; i < filteredCanBoList.length; i++) {
    final canBo = filteredCanBoList[i];
    final tenDonVi = canBo.unit?.fullPath ?? 'N/A';
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(i + 1),
      TextCellValue(canBo.hoTen),
      TextCellValue(tenDonVi),
      TextCellValue(diaChi),
      TextCellValue(''),
    ]);
  }
  return ReportContent(header: header, rows: rows);
}

// --- MẪU 03 - 38 (HÀM RỖNG - TODO) ---

/// Mẫu 03: Danh sách CSM có thân nhân ở nước ngoài
ReportContent generateMau03ThanNhanNuocNgoai(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN (ĐƠN VỊ)',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN (CHA, MẸ)',
    'HỌ, TÊN THÂN NHÂN Ở NN',
    'QUAN HỆ',
    'QUỐC TỊCH',
    'LÝ DO ĐI\nVƯỢT BIÊN',
    'LÝ DO ĐI\nBẢO LÃNH',
    'LÝ DO ĐI\nXKLĐ',
    'LÝ DO ĐI\nDU HỌC',
    'GHI CHÚ',
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final thanNhanNuocNgoai = canBo.diNuocNgoai;

    final diaChi = _getDiaChiHienNay(canBo);
    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';

    // Nếu có nhiều thân nhân, lặp qua từng thân nhân
    if (thanNhanNuocNgoai.isNotEmpty) {
      for (final tn in thanNhanNuocNgoai) {
        rows.add([
          IntCellValue(stt++),
          TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath}'),
          TextCellValue(diaChi),
          TextCellValue(tenChaMe),
          TextCellValue(tn.hoTen),
          TextCellValue(tn.quanHe),
          TextCellValue(tn.quocGia),
          TextCellValue(tn.dienDi == DienDi.vuotBien.value ? 'X' : ''),
          TextCellValue(tn.dienDi == DienDi.baoLanh.value ? 'X' : ''),
          TextCellValue(tn.dienDi == DienDi.xuatKhauLaoDong.value ? 'X' : ''),
          TextCellValue(tn.dienDi == DienDi.duHoc.value ? 'X' : ''),
          TextCellValue(''),
        ]);
      }
    }
  }

  return ReportContent(header: header, rows: rows);
}

/// Logic tạo nội dung cho Mẫu 04: Danh sách CSM chưa có vợ nhưng đã có con / Có vợ nhưng chưa ĐKKH
ReportContent generateMau04ChuaCoVoCoCon(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN VỢ, CON\n(NĂM SINH)',
    'LÝ DO CÓ CON',
    'GIỚI TÍNH\n(TRAI)',
    'GIỚI TÍNH\n(GÁI)',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final tt = canBo.trangThaiGiaDinh;

    // Logic đơn giản hóa: Tạo 1 dòng chính cho CSM, và thêm các thông tin phụ vào cột tương ứng.
    // Nếu có nhiều con, hoặc cả vợ và con, cần lặp (iterator) để đảm bảo tất cả được ghi lại.

    // --- Lấy thông tin Con ---
    // Giả định: con được lưu trong `thanNhanList` với quan hệ là 'Con'
    final List<String> conInfo = [];
    int soConTrai = 0;
    int soConGai = 0;

    // --- Lấy thông tin Vợ/Chồng ---
    final List<String> voChongInfo = [];
    final voChongConCai = canBo.voChongConCai;
    if (voChongConCai != null) {
      voChongInfo.add('${voChongConCai.tenVoChong})');
    }

    // --- Tổng hợp tên vợ, con ---
    final voConText = (voChongInfo + conInfo).join('\n');

    // Lý do có con (Giả định thông tin này được lưu riêng)
    final lyDo = voChongConCai?.lyDoCoCon ?? '';

    // Ghi chú

    rows.add([
      IntCellValue(stt++),
      TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}'),
      TextCellValue(diaChi),
      TextCellValue(voConText),
      TextCellValue(lyDo),
      TextCellValue(soConTrai > 0 ? '$soConTrai' : ''), // Cột TRAI
      TextCellValue(soConGai > 0 ? '$soConGai' : ''), // Cột GÁI
      TextCellValue(''),
    ]);
  }
  return ReportContent(header: header, rows: rows);
}

/// Mẫu 05: Danh sách CSM là con ngụy quân
ReportContent generateMau05ConNguyQuan(List<CanBoModel> filteredCanBoList) {
  // TODO: Add actual logic for Mau 05
  return generateDefaultContent(filteredCanBoList);
}

/// Mẫu 06: Danh sách CSM là con ngụy quyền
ReportContent generateMau06ConNguyQuyen(List<CanBoModel> filteredCanBoList) {
  // TODO: Add actual logic for Mau 06
  return generateDefaultContent(filteredCanBoList);
}

/// Logic tạo nội dung cho Mẫu 07: Danh sách CSM đã bị xử lý vi phạm hành chính
ReportContent generateMau07XuLyViPhamHanhChinh(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN\nCHA, MẸ',
    'THỜI GIAN\nVI PHẠM',
    'NỘI DUNG\nVI PHẠM',
    'PHẠT TIỀN', // Hình thức xử lý
    'PHẠT TÙ', // Hình thức xử lý
    'HƯỞNG ÁN TREO', // Hình thức xử lý
    'CHƯA XỬ LÝ', // Hình thức xử lý
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final tienAnTienSu = canBo.viPhamPhapLuat
        .where((v) => v.loaiViPham == LoaiViPham.hanhChinh.value);

    // Giả định thông tin cha mẹ được lấy từ thanNhanList
    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';

    // Giả định thông tin chi tiết vi phạm hành chính được lưu trong tienAnTienSu
    final thoiGianVP = tienAnTienSu.first.thoiGianViPham;
    final noiDungVP = tienAnTienSu.first.noiDungViPham;
    final hinhThucXL = tienAnTienSu.first.hinhThucXuLy;
    final mucDoXL = tienAnTienSu.first.mucDoXuLy;

    rows.add([
      IntCellValue(stt++),
      TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}'),
      TextCellValue(diaChi),
      TextCellValue(tenChaMe),
      TextCellValue(thoiGianVP),
      TextCellValue(noiDungVP),
      // Hình thức xử lý (Đánh dấu X vào cột tương ứng)
      TextCellValue(hinhThucXL == HinhThucXuLy.phatTien.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.tuGiam.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.anTreo.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.chuaXuLy.value ? mucDoXL : ''),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 08: Danh sách CSM bị (gây) tai nạn giao thông
ReportContent generateMau08TaiNanGiaoThong(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN\nCHA, MẸ',
    'THỜI GIAN\nVI PHẠM',
    'LÝ DO\nGÂY TAI NẠN',
    'HẬU QUẢ',
    'PHẠT TIỀN', // Hình thức xử lý
    'PHẠT TÙ', // Hình thức xử lý
    'HƯỞNG ÁN TREO', // Hình thức xử lý
    'CHƯA XỬ LÝ', // Hình thức xử lý
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final tienAnTienSu = canBo.viPhamPhapLuat
        .where((v) => v.loaiViPham == LoaiViPham.tngt.value);

    // Giả định thông tin cha mẹ được lấy từ thanNhanList
    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';

    // Giả định thông tin chi tiết vi phạm hành chính được lưu trong tienAnTienSu
    final thoiGianVP = tienAnTienSu.first.thoiGianViPham;
    final lyDoViPham = tienAnTienSu.first.lyDoViPham;
    final hinhThucXL = tienAnTienSu.first.hinhThucXuLy;
    final hauQua = tienAnTienSu.first.hauQua;
    final mucDoXL = tienAnTienSu.first.mucDoXuLy;

    rows.add([
      IntCellValue(stt++),
      TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}'),
      TextCellValue(diaChi),
      TextCellValue(tenChaMe),
      TextCellValue(thoiGianVP),
      TextCellValue(lyDoViPham),
      TextCellValue(hauQua),
      // Hình thức xử lý (Đánh dấu X vào cột tương ứng)
      TextCellValue(hinhThucXL == HinhThucXuLy.phatTien.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.tuGiam.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.anTreo.value ? mucDoXL : ''),
      TextCellValue(hinhThucXL == HinhThucXuLy.chuaXuLy.value ? mucDoXL : ''),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Logic tạo nội dung cho Mẫu 09: Danh sách CSM mù chữ, đọc viết chậm, không biết đọc, không biết viết
ReportContent generateMau09MuChuDocVietCham(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'DÂN TỘC',
    'TRÌNH ĐỘ ĐỌC VIẾT',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final trinhDo = canBo.trinhDoVanHoa;

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.danToc ?? ''),
      TextCellValue(trinhDo ?? ''),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Logic tạo nội dung cho Mẫu 10: Danh sách CSM có hoàn cảnh gia đình đặc biệt khó khăn
ReportContent generateMau10GiaDinhDacBietKhoKhan(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HOÀN CẢNH GIA ĐÌNH',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final hoanCanh = canBo.trangThaiGiaDinh?.moTaKhoKhan;

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(hoanCanh ?? ''),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 11: Danh sách CSM đã đi nước ngoài
ReportContent generateMau11DaDiNuocNgoai(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN (ĐƠN VỊ)',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN (CHA, MẸ)',
    'THỜI GIAN ĐI',
    'QUỐC TỊCH',
    'LÝ DO ĐI\nVƯỢT BIÊN',
    'LÝ DO ĐI\nBẢO LÃNH',
    'LÝ DO ĐI\nXKLĐ',
    'LÝ DO ĐI\nDU HỌC',
    'GHI CHÚ',
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final thanNhanNuocNgoai = canBo.diNuocNgoai;

    final diaChi = _getDiaChiHienNay(canBo);
    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';

    // Nếu có nhiều thân nhân, lặp qua từng thân nhân
    if (thanNhanNuocNgoai.isNotEmpty) {
      for (final tn in thanNhanNuocNgoai) {
        if (tn.quanHe == QuanHe.toi.value) {
          rows.add([
            IntCellValue(stt++),
            TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath}'),
            TextCellValue(diaChi),
            TextCellValue(tenChaMe),
            TextCellValue(tn.hoTen),
            TextCellValue(tn.quanHe),
            TextCellValue(tn.quocGia),
            TextCellValue(tn.dienDi == DienDi.vuotBien.value ? 'X' : ''),
            TextCellValue(tn.dienDi == DienDi.baoLanh.value ? 'X' : ''),
            TextCellValue(tn.dienDi == DienDi.xuatKhauLaoDong.value ? 'X' : ''),
            TextCellValue(tn.dienDi == DienDi.duHoc.value ? 'X' : ''),
            TextCellValue(''),
          ]);
        }
      }
    }
  }

  return ReportContent(header: header, rows: rows);
}

/// Logic tạo nội dung cho Mẫu 12: Danh sách CSM có cha chết, mẹ chết, chết cả cha lẫn mẹ
ReportContent generateMau12ChaChetMeChet(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ VÀ TÊN CHA, MẸ\n(CHẾT NĂM)',
    'LÝ DO CHẾT',
    'HỌ VÀ TÊN\nNGƯỜI ĐANG NUÔI DƯỠNG',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final tt = canBo.trangThaiGiaDinh;

    // --- Xử lý thông tin Cha, Mẹ ---
    final List<String> chaMeChetInfo = [];
    final List<String> lyDoChetInfo = [];

    // Giả định: Tên cha/mẹ được lấy từ thanNhanList
    final cha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value && g.daMat);
    final me = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value && g.daMat);

    // Thông tin Cha
    if (cha != null) {
      final namChet = cha.thoiGianMat;
      chaMeChetInfo.add('${cha.hoTen} (chết $namChet)');
    }

    // Thông tin Mẹ
    if (me != null) {
      final namChet = me.thoiGianMat;
      chaMeChetInfo.add('${me.hoTen} (chết $namChet)');
    }

    final chaMeText = chaMeChetInfo.join('\n');
    final lyDoText = lyDoChetInfo.join('\n');

    // Giả định: Tên người nuôi dưỡng được lưu trong trường `nguoiNuoiDuong`
    final nguoiNuoiDuong = canBo.trangThaiGiaDinh?.songVoiAi ?? '';

    rows.add([
      IntCellValue(stt++),
      TextCellValue('${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}'),
      TextCellValue(diaChi),
      TextCellValue(chaMeText),
      TextCellValue(lyDoText),
      TextCellValue(nguoiNuoiDuong),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 13: Danh sách CSM tham gia băng nhóm tối phạm
ReportContent generateMau13ThamGiaBangNhomToiPham(
    List<CanBoModel> filteredCanBoList) {
  // TODO: Add actual logic for Mau 13
  return generateDefaultContent(filteredCanBoList);
}

/// Logic tạo nội dung cho Mẫu 14: Danh sách CSM có xăm, chạm trên thân thể
ReportContent generateMau14XamChamTrenThanThe(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ TÊN CHA, MẸ',
    'NỘI DUNG XĂM',
    'VỊ TRÍ, DIỆN TÍCH HÌNH XĂM',
    'Ý NGHĨA HÌNH XĂM',
    'LÝ DO THỜI GIAN XĂM',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final hinhXam = canBo.hinhXam;

    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';
    // Để đơn giản, gộp các thông tin chi tiết vào một chuỗi nếu không có cấu trúc riêng

    // Nếu có cấu trúc riêng (ví dụ: HinhXamModel), cần phân tích ra các trường sau:
    // final noiDungXam = tienAnTienSu?.hinhXam.noiDung ?? '';
    // final viTriDienTich = tienAnTienSu?.hinhXam.viTriDienTich ?? '';
    // final yNghia = tienAnTienSu?.hinhXam.yNghia ?? '';
    // final lyDoThoiGian = tienAnTienSu?.hinhXam.lyDoThoiGian ?? '';

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(tenChaMe),
      TextCellValue(hinhXam.first.noiDungXam), // Dùng chung cho Nội dung xăm
      TextCellValue(
          '${hinhXam.first.viTri}\n${hinhXam.first.kichThuoc}'), // Vị trí, diện tích
      TextCellValue(hinhXam.first.yNghia), // Ý nghĩa
      TextCellValue(hinhXam.first.lyDoXam), // Lý do thời gian xăm
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 15: Danh sách CSM làm ăn xa
ReportContent generateMau15LamAnXa(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'NGHỀ NGHIỆP, NƠI LÀM, THU NHẬP',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    final ngheNghiep = canBo.congViec;

    // Giả định: Gộp các thông tin liên quan đến công việc
    final ngheNghiepText = [
      ngheNghiep?.congViec ?? '',
      canBo.diaChiList.firstWhereOrNull(
          (d) => d.loaiDiaChi == AddressType.noiLamViec.value),
      ngheNghiep?.thuNhap ?? ''
    ].join(', ');

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(ngheNghiepText),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 16: Danh sách CSM là người dân tộc thiểu số
ReportContent generateMau16NguoiDanTocThieuSo(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'DÂN TỘC'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.danToc.toDanTocVietNam()?.displayName ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 17: Danh sách CSM là người theo đạo
ReportContent generateMau17NguoiTheoDao(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'TÔN GIÁO'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.tonGiao.toTonGiaoVietNam()?.displayName ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 18: Danh sách CSM tình nguyện phục vụ lâu dài trong Quân đội
ReportContent generateMau18TinhNguyenLauDai(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.thongTinBoSung?.moTaNguyenVongLauDai ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 19: Danh sách CSM có người thân đi tù
ReportContent generateMau19NguoiThanDiTu(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String ghiChu = '';
    if (canBo.viPhamPhapLuat.isNotEmpty) {
      final nguoiThanDiTu = canBo.viPhamPhapLuat
          .where((v) => v.hinhThucXuLy == HinhThucXuLy.tuGiam.value);
      if (nguoiThanDiTu.isNotEmpty) {
        ghiChu = nguoiThanDiTu
            .map((e) =>
                '${e.quanHe} - ${e.tenNguoiViPham} - ${e.mucDoXuLy} - ${e.lyDoViPham}')
            .join('; ');
      }
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(ghiChu),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 20: Danh sách CSM là thanh niên làm nghề biển
ReportContent generateMau20ThanhNienLamNgheBien(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 21: Danh sách CSM là con thương binh, bệnh binh
ReportContent generateMau21ConThuongBinhBenhBinh(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.moTaThuongBenhBinh ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 22: Danh sách CSM là con cán bộ công tác trong Quân đội
ReportContent generateMau22ConCanBoQuanDoi(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.moTaNguoiThanQuanDoi ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 23: Danh sách CSM là con, cháu liệt sĩ
ReportContent generateMau23ConChauLietSi(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.moTaLietSi ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 24: Danh sách CSM là cháu Mẹ VNAH
ReportContent generateMau24ChauMeVNAH(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.moTaMeVNAH ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 25: Danh sách CSM nghiện thuốc lá, rượu
ReportContent generateMau25NghienThuocLaRuou(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String ghiChu = canBo.thoiQuen != null
        ? 'Thuốc lá: ${canBo.thoiQuen?.moTaThuoc ?? ''}; Rượu: ${canBo.thoiQuen?.moTaRuou ?? ''}'
        : '';

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(ghiChu),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 26: Danh sách CSM tham gia mạng xã hội
ReportContent generateMau26ThamGiaMangXaHoi(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'ĐỊA CHỈ IP',
    'TÊN FACEBOOK/ ZALO/ INSTAGRAM',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String tenMangXaHoi = '';
    if (canBo.mangXaHoi.isNotEmpty) {
      tenMangXaHoi = canBo.mangXaHoi
          .map((m) => '${m.nenTang.toNenTang()?.displayName} (${m.taiKhoan})')
          .join('\n');
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(tenMangXaHoi),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 27: Danh sách CSM nhuộm tóc
ReportContent generateMau27NhuomToc(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'MÀU NHUỘM, NĂM NHUỘM',
    'LÝ DO',
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.thoiQuen?.moTaNhuomToc ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 28: Danh sách CSM học trung cấp, cao đẳng, đại học
ReportContent generateMau28HocTrungCapDaiHoc(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'TRƯỜNG HỌC',
    'CHUYÊN NGÀNH'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.hocVan?.tenTruong ?? ''),
      TextCellValue(canBo.hocVan?.chuyenNganh ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 29: Danh sách CSM là con cán bộ, đảng viên
ReportContent generateMau29ConCanBoDangVien(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ TÊN ĐAẢNG VIÊN',
    'QUAN HỆ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.thongTinCanBo ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 30: Danh sách CSM là đảng viên
ReportContent generateMau30LaDangVien(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ\nNGÀY VÀO ĐẢNG',
    'HỌ VÀ TÊN CHA, MẸ\nCHỖ Ở HIỆN NAY',
    'DÂN TỘC',
    'TÔN GIÁO',
    'VĂN HOÁ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String col1 = '${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}';
    if (canBo.ngayVaoDang != null) {
      final ngayVaoDangStr =
          DateFormat('dd/MM/yyyy').format(canBo.ngayVaoDang!);
      col1 += '\n$ngayVaoDangStr';
    }
    String tenChaMe = '';
    final cha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value);
    final me = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value);
    if (cha != null) {
      tenChaMe += '${cha.hoTen}\n';
    }
    if (me != null) {
      tenChaMe += '${me.hoTen}\n$diaChi';
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(col1),
      TextCellValue(tenChaMe),
      TextCellValue(diaChi),
      TextCellValue(canBo.danToc.toDanTocVietNam()?.displayName ?? ''),
      TextCellValue(canBo.tonGiao.toTonGiaoVietNam()?.displayName ?? ''),
      TextCellValue(canBo.trinhDoVanHoa.toTrinhDoVanHoa()?.displayName ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 31: Danh sách CSM có người yêu
ReportContent generateMau31CoNguoiYeu(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'TÊN NGƯỜI YÊU',
    'TUỔI',
    'SĐT'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String tuoi = '';
    if (canBo.thongTinBoSung?.nguoiYeu?.ngaySinh != null) {
      final namSinh = canBo.thongTinBoSung!.nguoiYeu!.ngaySinh!.year;
      final currentYear = DateTime.now().year;
      tuoi = (currentYear - namSinh).toString();
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.thongTinBoSung?.nguoiYeu?.hoTen ?? ''),
      TextCellValue(tuoi),
      TextCellValue(canBo.thongTinBoSung?.nguoiYeu?.soDienThoai ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 32: Danh sách CSM có vợ, con
ReportContent generateMau32CoVoCon(List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ TÊN VỢ',
    'NGHỀ NGHIỆP',
    'HỌ VÀ TÊN CON, NĂM SINH'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String tenVo = '';
    if (canBo.thanhVienGiaDinh.isNotEmpty) {
      final vo = canBo.thanhVienGiaDinh
          .firstWhereOrNull((g) => g.quanHe == QuanHe.vo.value);
      if (vo != null) {
        tenVo = vo.hoTen;
      }
    }
    String ngheNghiepVo = '';
    if (canBo.thanhVienGiaDinh.isNotEmpty) {
      final vo = canBo.thanhVienGiaDinh
          .firstWhereOrNull((g) => g.quanHe == QuanHe.vo.value);
      if (vo != null) {
        ngheNghiepVo = vo.ngheNghiep ?? '';
      }
    }
    String conInfo = '';
    final conList = canBo.thanhVienGiaDinh.where((g) =>
        g.quanHe == QuanHe.conTrai.value || g.quanHe == QuanHe.conGai.value);
    for (final con in conList) {
      conInfo += '${con.hoTen}, ${con.ngaySinh}\n';
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(tenVo),
      TextCellValue(ngheNghiepVo),
      TextCellValue(conInfo),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 33: Danh sách CSM có vợ, con (đã đăng ký kết hôn)
ReportContent generateMau33CoVoConDaDangKyKetHon(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'HỌ TÊN VỢ',
    'NGHỀ NGHIỆP',
    'HỌ VÀ TÊN CON, NĂM SINH'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);
    String tenVo = '';
    if (canBo.thanhVienGiaDinh.isNotEmpty) {
      final vo = canBo.thanhVienGiaDinh
          .firstWhereOrNull((g) => g.quanHe == QuanHe.vo.value);
      if (vo != null) {
        tenVo = vo.hoTen;
      }
    }
    String ngheNghiepVo = '';
    if (canBo.thanhVienGiaDinh.isNotEmpty) {
      final vo = canBo.thanhVienGiaDinh
          .firstWhereOrNull((g) => g.quanHe == QuanHe.vo.value);
      if (vo != null) {
        ngheNghiepVo = vo.ngheNghiep ?? '';
      }
    }
    String conInfo = '';
    final conList = canBo.thanhVienGiaDinh.where((g) =>
        g.quanHe == QuanHe.conTrai.value || g.quanHe == QuanHe.conGai.value);
    for (final con in conList) {
      conInfo += '${con.hoTen}, ${con.ngaySinh}\n';
    }

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(tenVo),
      TextCellValue(ngheNghiepVo),
      TextCellValue(conInfo),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 34: Danh sách CSM là quân nhân tạo nguồn địa phương
ReportContent generateMau34QuanNhanTaoNguonDiaPhuong(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN\nĐƠN VỊ',
    'DÂN TỘC\nTÔN GIÁO',
    'NGUYÊN QUÁN\nTRÚ QUÁN',
    'HỌ VÀ TÊN CHA, MẸ',
    'ĐẢNG, ĐOÀN, HỌC VẤN',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final col1 = '${canBo.hoTen}\n${canBo.unit?.fullPath ?? 'N/A'}';
    final col2 =
        '${canBo.danToc.toDanTocVietNam()?.displayName ?? ''}\n${canBo.tonGiao.toTonGiaoVietNam()?.displayName ?? ''}';
    final diaChi = _getDiaChiHienNay(canBo);
    final tenCha = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value)
        ?.hoTen;
    final tenMe = canBo.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value)
        ?.hoTen;
    final tenChaMe = '$tenCha\n$tenMe';
    final dangDoanHocVan = [
      canBo.laDangVien == true ? 'Đảng viên' : '',
      canBo.laDoanVien == true ? 'Đoàn viên' : '',
      canBo.trinhDoVanHoa.toTrinhDoVanHoa()?.displayName ?? ''
    ].where((element) => element.isNotEmpty).join(', ');

    rows.add([
      IntCellValue(stt++),
      TextCellValue(col1),
      TextCellValue(col2),
      TextCellValue(diaChi),
      TextCellValue(tenChaMe),
      TextCellValue(dangDoanHocVan),
      TextCellValue(''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 35: Danh sách CSM có người thân mắc bệnh hiểm nghèo
ReportContent generateMau35NguoiThanMacBenhHiemNgheo(
    List<CanBoModel> filteredCanBoList) {
  final List<String> header = [
    'TT',
    'HỌ VÀ TÊN',
    'ĐƠN VỊ',
    'CHỖ Ở HIỆN NAY',
    'LÝ DO',
    'THỜI GIAN',
    'GHI CHÚ'
  ];
  final List<List<CellValue>> rows = [];
  int stt = 1;

  for (final canBo in filteredCanBoList) {
    final diaChi = _getDiaChiHienNay(canBo);

    rows.add([
      IntCellValue(stt++),
      TextCellValue(canBo.hoTen),
      TextCellValue(canBo.unit?.fullPath ?? 'N/A'),
      TextCellValue(diaChi),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.benhNguoiThanDangMac ?? ''),
      TextCellValue(canBo.lichSuGiaDinhDacBiet?.thoiGianBenhNguoiThan ?? ''),
    ]);
  }

  return ReportContent(header: header, rows: rows);
}

/// Mẫu 36: TỔNG HỢP CHUNG
ReportContent generateMau36TongHopChung(List<CanBoModel> filteredCanBoList) {
  // Mẫu này thường trả về toàn bộ danh sách để tổng hợp
  return generateDefaultContent(filteredCanBoList);
}

/// Mẫu 37: TỔNG HỢP CLCT CSM 2024
ReportContent generateMau37TongHopCLCT(List<CanBoModel> filteredCanBoList) {
  // Mẫu này thường trả về toàn bộ danh sách để tổng hợp
  return generateDefaultContent(filteredCanBoList);
}

/// Mẫu 38: TỔNG HỢP TRƯỜNG HỢP ĐẶC BIỆT
ReportContent generateMau38TongHopTruongHopDacBiet(
    List<CanBoModel> filteredCanBoList) {
  // TODO: Add actual logic for Mau 38
  return generateDefaultContent(filteredCanBoList);
}

// -------------------------------------------------------------------
// II. MAP ÁNH XẠ REPORT TYPE VỚI HÀM TẠO NỘI DUNG (HOÀN THIỆN)
// -------------------------------------------------------------------

typedef ContentGenerator = ReportContent Function(
    List<CanBoModel> filteredCanBoList);

final Map<ReportType, ContentGenerator> reportContentGenerators = {
  ReportType.defaultType: generateDefaultContent,
  // Mẫu 01 - 10
  ReportType.conNgoaiHon: generateMau01ConNgoaiHon,
  ReportType.chaMeLyHon: generateMau02ChaMeLyHon,
  ReportType.thanNhanNuocNgoai: generateMau03ThanNhanNuocNgoai,
  ReportType.chuaCoVoCoCon: generateMau04ChuaCoVoCoCon,
  ReportType.conNguyQuan: generateMau05ConNguyQuan,
  ReportType.conNguyQuyen: generateMau06ConNguyQuyen,
  ReportType.xuLyViPhamHanhChinh: generateMau07XuLyViPhamHanhChinh,
  ReportType.taiNanGiaoThong: generateMau08TaiNanGiaoThong,
  ReportType.muChuDocVietCham: generateMau09MuChuDocVietCham,
  ReportType.giaDinhDacBietKhoKhan: generateMau10GiaDinhDacBietKhoKhan,

  // Mẫu 11 - 20
  ReportType.daDiNuocNgoai: generateMau11DaDiNuocNgoai,
  ReportType.chaChetMeChet: generateMau12ChaChetMeChet,
  ReportType.thamGiaBangNhomToiPham: generateMau13ThamGiaBangNhomToiPham,
  ReportType.xamChamTrenThanThe: generateMau14XamChamTrenThanThe,
  ReportType.lamAnXa: generateMau15LamAnXa,
  ReportType.nguoiDanTocThieuSo: generateMau16NguoiDanTocThieuSo,
  ReportType.nguoiTheoDao: generateMau17NguoiTheoDao,
  ReportType.tinhNguyenLauDai: generateMau18TinhNguyenLauDai,
  ReportType.nguoiThanDiTu: generateMau19NguoiThanDiTu,
  ReportType.thanhNienLamNgheBien: generateMau20ThanhNienLamNgheBien,

  // Mẫu 21 - 30
  ReportType.conThuongBinhBenhBinh: generateMau21ConThuongBinhBenhBinh,
  ReportType.conCanBoQuanDoi: generateMau22ConCanBoQuanDoi,
  ReportType.conChauLietSi: generateMau23ConChauLietSi,
  ReportType.chauMeVNAH: generateMau24ChauMeVNAH,
  ReportType.nghienThuocLaRuou: generateMau25NghienThuocLaRuou,
  ReportType.thamGiaMangXaHoi: generateMau26ThamGiaMangXaHoi,
  ReportType.nhuomToc: generateMau27NhuomToc,
  ReportType.hocTrungCapDaiHoc: generateMau28HocTrungCapDaiHoc,
  ReportType.conCanBoDangVien: generateMau29ConCanBoDangVien,
  ReportType.laDangVien: generateMau30LaDangVien,

  // Mẫu 31 - 38
  ReportType.coNguoiYeu: generateMau31CoNguoiYeu,
  ReportType.coVoCon: generateMau32CoVoCon,
  ReportType.coVoConDaDangKyKetHon: generateMau33CoVoConDaDangKyKetHon,
  ReportType.quanNhanTaoNguonDiaPhuong: generateMau34QuanNhanTaoNguonDiaPhuong,
  ReportType.nguoiThanMacBenhHiemNgheo: generateMau35NguoiThanMacBenhHiemNgheo,
  ReportType.tongHopChung: generateMau36TongHopChung,
  ReportType.tongHopCLCT: generateMau37TongHopCLCT,
  ReportType.tongHopTruongHopDacBiet: generateMau38TongHopTruongHopDacBiet,
};

// -------------------------------------------------------------------
// III. HÀM ĐIỀU HƯỚNG CHÍNH (GIỮ NGUYÊN)
// -------------------------------------------------------------------

/// Hàm điều hướng chính
ReportContent getContentForReport(
    ReportType type, List<CanBoModel> filteredCanBoList) {
  final generator = reportContentGenerators[type];
  if (generator != null) {
    return generator(filteredCanBoList);
  }
  // Fallback nếu không tìm thấy cấu hình
  if (kDebugMode) {
    debugPrint('Lỗi: Không tìm thấy Content Generator cho ReportType: $type');
  }
  return generateDefaultContent(filteredCanBoList);
}
