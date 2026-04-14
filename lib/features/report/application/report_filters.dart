// lib/features/report/application/report_filters.dart

import 'package:flutter/foundation.dart';


import '../../../data/models/01_can_bo_model.dart';
import '../../../utils/enums/cong_viec_enum.dart';
import '../../../utils/enums/dan_toc.dart';
import '../../../utils/enums/hinh_thuc_xu_ly_enum.dart';
import '../../../utils/enums/hoan_canh_gia_dinh_enum.dart';
import '../../../utils/enums/loai_vi_pham_enum.dart';
import '../../../utils/enums/quan_he_enum.dart';
import '../../../utils/enums/ton_giao.dart';
import '../../../utils/enums/trinh_do_van_hoa_enum.dart';
import '../../../utils/report_constants.dart';
import '../../address_info/presentation/widgets/address_lookup_widget.dart';

// -------------------------------------------------------------------
// I. TYPEDEF VÀ CÁC HÀM LỌC (FILTER FUNCTIONS)
// -------------------------------------------------------------------

typedef CanBoFilter = List<CanBoModel> Function(List<CanBoModel> allCanBo);

/// Mẫu 01: Danh sách CSM là con ngoại hôn
List<CanBoModel> filterMau01ConNgoaiHon(List<CanBoModel> allCanBo) {
  // Logic lọc cho Mẫu 01
  return allCanBo.where((cb) {
    bool res = false;
    if (cb.trangThaiGiaDinh?.laConNgoaiHon == true) {
      res = true;
    }
    return res;
  }).toList();
}

/// Mẫu 02: Danh sách CSM có cha, mẹ ly hôn
List<CanBoModel> filterMau02ChaMeLyHon(List<CanBoModel> allCanBo) {
  // Logic lọc cho Mẫu 02
  return allCanBo.where((cb) {
    bool res = false;
    if (cb.trangThaiGiaDinh?.boMeLyHon == true) {
      res = true;
    }
    return res;
  }).toList();
}

/// Mẫu 03: Danh sách CSM có thân nhân ở nước ngoài
List<CanBoModel> filterMau03ThanNhanNuocNgoai(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.diNuocNgoai.isNotEmpty).toList();
}

/// Mẫu 04: Danh sách CSM chưa có vợ nhưng đã có con / Có vợ nhưng chưa ĐKKH
List<CanBoModel> filterMau04ChuaCoVoCoCon(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) {
    final tt = cb.voChongConCai;
    if (tt == null) return false;
// Có con HOẶC có vợ/chồng nhưng chưa ĐKKH
    return tt.coCon || (tt.daKetHon && tt.daDangKyKetHon);
  }).toList();
}

/// Mẫu 05: Danh sách CSM là con ngụy quân
List<CanBoModel> filterMau05ConNguyQuan(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.conNguyQuan ?? false)
      .toList();
}

/// Mẫu 06: Danh sách CSM là con ngụy quyền
List<CanBoModel> filterMau06ConNguyQuyen(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.conNguyQuan ?? false)
      .toList();
}

/// Mẫu 07: Danh sách CSM đã bị xử lý vi phạm hành chính
List<CanBoModel> filterMau07XuLyViPhamHanhChinh(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.viPhamPhapLuat
          .where((v) => v.loaiViPham == LoaiViPham.hanhChinh.value)
          .isNotEmpty)
      .toList();
}

/// Mẫu 08: Danh sách CSM bị (gây) tai nạn giao thông
List<CanBoModel> filterMau08TaiNanGiaoThong(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.viPhamPhapLuat
          .where((v) => v.loaiViPham == LoaiViPham.tngt.value)
          .isNotEmpty)
      .toList();
}

/// Mẫu 09: Danh sách CSM mù chữ, đọc viết chậm, không biết đọc/viết
List<CanBoModel> filterMau09MuChuDocVietCham(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) {
    final trinhDo = cb.trinhDoVanHoa;
    // Lọc các trường hợp: Mù chữ, đọc viết chậm, không biết đọc, không biết viết
    return trinhDo == TrinhDoVanHoa.khongBietChu.value ||
        trinhDo == TrinhDoVanHoa.khongBietDoc.value ||
        trinhDo == TrinhDoVanHoa.khongBietViet.value;
  }).toList();
}

/// Mẫu 10: Danh sách CSM có hoàn cảnh gia đình đặc biệt khó khăn
List<CanBoModel> filterMau10GiaDinhDacBietKhoKhan(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) =>
          cb.trangThaiGiaDinh?.hoanCanhGiaDinh == HoanCanhGiaDinh.khoKhan.value)
      .toList();
}

/// Mẫu 11: Danh sách CSM đã đi nước ngoài
List<CanBoModel> filterMau11DaDiNuocNgoai(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) {
    return cb.diNuocNgoai.where((d) => d.quanHe == QuanHe.toi.value).isNotEmpty;
  }).toList();
}

/// Mẫu 12: Danh sách CSM có cha chết, mẹ chết, chết cả cha lẫn mẹ
List<CanBoModel> filterMau12ChaChetMeChet(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) {
    bool res = false;
    final cha = cb.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.boDe.value);
    final me = cb.thanhVienGiaDinh
        .firstWhereOrNull((g) => g.quanHe == QuanHe.meDe.value);
    res = (cha != null && cha.daMat) || (me != null && me.daMat);
    return res;
  }).toList();
}

/// Mẫu 13: Danh sách CSM tham gia băng nhóm tối phạm
List<CanBoModel> filterMau13ThamGiaBangNhomToiPham(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => false).toList();
}

/// Mẫu 14: Danh sách CSM có xăm, chàm trên thân thể
List<CanBoModel> filterMau14XamChamTrenThanThe(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.hinhXam.isNotEmpty).toList();
}

/// Mẫu 15: Danh sách CSM làm ăn xa
List<CanBoModel> filterMau15LamAnXa(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.congViec?.lamAnXa ?? false).toList();
}

/// Mẫu 16: Danh sách CSM là người dân tộc thiểu số
List<CanBoModel> filterMau16NguoiDanTocThieuSo(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.danToc != DanTocVietNam.kinh.value).toList();
}

/// Mẫu 17: Danh sách CSM là người theo đạo
List<CanBoModel> filterMau17NguoiTheoDao(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.tonGiao != TonGiaoVietNam.khong.value)
      .toList();
}

/// Mẫu 18: Danh sách CSM tình nguyện phục vụ lâu dài trong Quân đội
List<CanBoModel> filterMau18TinhNguyenLauDai(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => false).toList();
}

/// Mẫu 19: Danh sách CSM có người thân đi tù
List<CanBoModel> filterMau19NguoiThanDiTu(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) {
    return cb.viPhamPhapLuat
        .where((v) => v.hinhThucXuLy == HinhThucXuLy.tuGiam.value)
        .isNotEmpty;
  }).toList();
}

/// Mẫu 20: Danh sách CSM là thanh niên làm nghề biển
List<CanBoModel> filterMau20ThanhNienLamNgheBien(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.congViec?.congViec == CongViec.bien.value)
      .toList();
}

/// Mẫu 21: Danh sách CSM là con thương binh, bệnh binh
List<CanBoModel> filterMau21ConThuongBinhBenhBinh(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.conThuongBenhBinh ?? false)
      .toList();
}

/// Mẫu 22: Danh sách CSM là con cán bộ công tác trong Quân đội
List<CanBoModel> filterMau22ConCanBoQuanDoi(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.nguoiThanQuanDoi ?? false)
      .toList();
}

/// Mẫu 23: Danh sách CSM là con, cháu liệt sĩ
List<CanBoModel> filterMau23ConChauLietSi(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.conLietSi ?? false)
      .toList();
}

/// Mẫu 24: Danh sách CSM là cháu Mẹ VNAH
List<CanBoModel> filterMau24ChauMeVNAH(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.chauMeVNAH ?? false)
      .toList();
}

/// Mẫu 25: Danh sách CSM nghiện thuốc lá, rượu
List<CanBoModel> filterMau25NghienThuocLaRuou(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.thoiQuen?.nghienThuoc ?? false).toList();
}

/// Mẫu 26: Danh sách CSM tham gia mạng xã hội
List<CanBoModel> filterMau26ThamGiaMangXaHoi(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.mangXaHoi.isNotEmpty).toList();
}

/// Mẫu 27: Danh sách CSM nhuộm tóc
List<CanBoModel> filterMau27NhuomToc(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.thoiQuen?.coNhuomToc ?? false).toList();
}

/// Mẫu 28: Danh sách CSM học trung cấp, cao đẳng, đại học
List<CanBoModel> filterMau28HocTrungCapDaiHoc(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) =>
          cb.trinhDoVanHoa == TrinhDoVanHoa.caoDang.value ||
          cb.trinhDoVanHoa == TrinhDoVanHoa.daiHoc.value)
      .toList();
}

/// Mẫu 29: Danh sách CSM là con cán bộ, đảng viên
List<CanBoModel> filterMau29ConCanBoDangVien(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.conCanBoDangVien ?? false)
      .toList();
}

/// Mẫu 30: Danh sách CSM là đảng viên
List<CanBoModel> filterMau30LaDangVien(List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => cb.laDangVien ?? false).toList();
}

/// Mẫu 31: Danh sách CSM có người yêu
List<CanBoModel> filterMau31CoNguoiYeu(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.thongTinBoSung?.coNguoiYeu ?? false)
      .toList();
}

/// Mẫu 32: Danh sách CSM có vợ, con
List<CanBoModel> filterMau32CoVoCon(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) =>
          cb.voChongConCai?.coCon ?? false || cb.voChongConCai!.daKetHon)
      .toList();
}

/// Mẫu 33: Danh sách CSM có vợ, con (đã đăng ký kết hôn)
List<CanBoModel> filterMau33CoVoConDaDangKyKetHon(List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.voChongConCai?.daDangKyKetHon ?? false)
      .toList();
}

/// Mẫu 34: Danh sách CSM là quân nhân tạo nguồn địa phương
List<CanBoModel> filterMau34QuanNhanTaoNguonDiaPhuong(
    List<CanBoModel> allCanBo) {
  return allCanBo.where((cb) => false).toList();
}

/// Mẫu 35: Danh sách CSM có người thân mắc bệnh hiểm nghèo
List<CanBoModel> filterMau35NguoiThanMacBenhHiemNgheo(
    List<CanBoModel> allCanBo) {
  return allCanBo
      .where((cb) => cb.lichSuGiaDinhDacBiet?.benhNguoiThanDangMac != null)
      .toList();
}

/// Mẫu 36: TỔNG HỢP CHUNG
List<CanBoModel> filterMau36TongHopChung(List<CanBoModel> allCanBo) {
  // Tổng hợp chung thường không có lọc, hoặc lọc theo tiêu chí cơ bản (VD: nhập ngũ năm 2024)
  return allCanBo;
}

/// Mẫu 37: TỔNG HỢP CLCT CSM 2024
List<CanBoModel> filterMau37TongHopCLCT(List<CanBoModel> allCanBo) {
  // Thường không lọc, chỉ trả về tất cả để tổng hợp
  return allCanBo;
}

/// Mẫu 38: TỔNG HỢP TRƯỜNG HỢP ĐẶC BIỆT
List<CanBoModel> filterMau38TongHopTruongHopDacBiet(List<CanBoModel> allCanBo) {
  // Thường là tập hợp của nhiều điều kiện đặc biệt khác
  return allCanBo.where((cb) => false).toList();
}

List<CanBoModel> filterDefault(List<CanBoModel> allCanBo) {
  // Thường là tập hợp của nhiều điều kiện đặc biệt khác
  return allCanBo;
}

// -------------------------------------------------------------------
// II. MAP ÁNH XẠ REPORT TYPE VỚI HÀM LỌC
// -------------------------------------------------------------------

final Map<ReportType, CanBoFilter> reportFilters = {
  ReportType.defaultType: filterDefault,
  ReportType.conNgoaiHon: filterMau01ConNgoaiHon,
  ReportType.chaMeLyHon: filterMau02ChaMeLyHon,
  ReportType.thanNhanNuocNgoai: filterMau03ThanNhanNuocNgoai,
  ReportType.chuaCoVoCoCon: filterMau04ChuaCoVoCoCon,
  ReportType.conNguyQuan: filterMau05ConNguyQuan,
  ReportType.conNguyQuyen: filterMau06ConNguyQuyen,
  ReportType.xuLyViPhamHanhChinh: filterMau07XuLyViPhamHanhChinh,
  ReportType.taiNanGiaoThong: filterMau08TaiNanGiaoThong,
  ReportType.muChuDocVietCham: filterMau09MuChuDocVietCham,
  ReportType.giaDinhDacBietKhoKhan: filterMau10GiaDinhDacBietKhoKhan,
  ReportType.daDiNuocNgoai: filterMau11DaDiNuocNgoai,
  ReportType.chaChetMeChet: filterMau12ChaChetMeChet,
  ReportType.thamGiaBangNhomToiPham: filterMau13ThamGiaBangNhomToiPham,
  ReportType.xamChamTrenThanThe: filterMau14XamChamTrenThanThe,
  ReportType.lamAnXa: filterMau15LamAnXa,
  ReportType.nguoiDanTocThieuSo: filterMau16NguoiDanTocThieuSo,
  ReportType.nguoiTheoDao: filterMau17NguoiTheoDao,
  ReportType.tinhNguyenLauDai: filterMau18TinhNguyenLauDai,
  ReportType.nguoiThanDiTu: filterMau19NguoiThanDiTu,
  ReportType.thanhNienLamNgheBien: filterMau20ThanhNienLamNgheBien,
  ReportType.conThuongBinhBenhBinh: filterMau21ConThuongBinhBenhBinh,
  ReportType.conCanBoQuanDoi: filterMau22ConCanBoQuanDoi,
  ReportType.conChauLietSi: filterMau23ConChauLietSi,
  ReportType.chauMeVNAH: filterMau24ChauMeVNAH,
  ReportType.nghienThuocLaRuou: filterMau25NghienThuocLaRuou,
  ReportType.thamGiaMangXaHoi: filterMau26ThamGiaMangXaHoi,
  ReportType.nhuomToc: filterMau27NhuomToc,
  ReportType.hocTrungCapDaiHoc: filterMau28HocTrungCapDaiHoc,
  ReportType.conCanBoDangVien: filterMau29ConCanBoDangVien,
  ReportType.laDangVien: filterMau30LaDangVien,
  ReportType.coNguoiYeu: filterMau31CoNguoiYeu,
  ReportType.coVoCon: filterMau32CoVoCon,
  ReportType.coVoConDaDangKyKetHon: filterMau33CoVoConDaDangKyKetHon,
  ReportType.quanNhanTaoNguonDiaPhuong: filterMau34QuanNhanTaoNguonDiaPhuong,
  ReportType.nguoiThanMacBenhHiemNgheo: filterMau35NguoiThanMacBenhHiemNgheo,
  ReportType.tongHopChung: filterMau36TongHopChung,
  ReportType.tongHopCLCT: filterMau37TongHopCLCT,
  ReportType.tongHopTruongHopDacBiet: filterMau38TongHopTruongHopDacBiet,
};

// -------------------------------------------------------------------
// III. HÀM CHÍNH (ĐƯỢC GỌI TỪ NOTIFIER/SERVICE)
// -------------------------------------------------------------------

List<CanBoModel> getFilteredCanBoList(
    ReportType type, List<CanBoModel> allCanBo) {
  final filterFunction = reportFilters[type];

  if (filterFunction != null) {
    return filterFunction(allCanBo);
  } else {
    debugPrint(
        '⚠️ WARN: Không tìm thấy hàm lọc (Filter Function) cho ReportType: $type');
    return [];
  }
}
