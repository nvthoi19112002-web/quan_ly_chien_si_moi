// lib/features/can_bo_management/application/can_bo_notifier.dart (ĐÃ CẬP NHẬT)

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';

import '../../../data/models/01_can_bo_model.dart';
import '../../../data/models/02_unit_model.dart';
import '../../../data/models/03_thong_tin_suc_khoe_model.dart';
import '../../../data/models/04_thanh_vien_gia_dinh_model.dart';
import '../../../data/models/05_vi_pham_phap_luat_model.dart';
import '../../../data/models/06_dia_chi_model.dart';
import '../../../data/models/07_thong_tin_hoc_van_model.dart';
import '../../../data/models/08_thong_tin_thoi_quen_model.dart';
import '../../../data/models/09_trang_thai_gia_dinh_model.dart';
import '../../../data/models/10_thong_tin_hinh_xam_model.dart';
import '../../../data/models/11_mang_xa_hoi_model.dart';
import '../../../data/models/12_di_nuoc_ngoai_model.dart';
import '../../../data/models/13_thong_tin_cong_viec_model.dart';
import '../../../data/models/14_vo_chong_con_cai_model.dart';
import '../../../data/models/15_lich_su_gia_dinh_dac_biet_model.dart';
import '../../../data/models/16_thong_tin_cccd_model.dart';
import '../../../data/models/17_thong_tin_bo_sung_model.dart';
import '../../../data/repositories/can_bo_repository.dart';

// Quản lý trạng thái là danh sách CanBoModel
class CanBoNotifier extends StateNotifier<RealmResults<CanBoModel>?> {
  final CanBoRepository _repository;

  CanBoNotifier(this._repository) : super(null) {
    loadCanBos();
  }

  // Phương thức tải tất cả chiến sĩ
  void loadCanBos() {
    try {
      state = _repository.getAllCanBos();
    } catch (e) {
      print('Error loading Can Bos: $e');
      state = null;
    }
  }

  RealmResults<CanBoModel> getCanBosByUnit(UnitModel unit) {
    return _repository.getCanBosByUnit(unit);
  }

  // --- MỞ RỘNG PHƯƠNG THỨC THÊM chiến sĩ (ADD) ---
  void addCanBo({
    // ... (Các tham số giữ nguyên)
    required String hoTen,
    required String maSo,
    required DateTime ngaySinh,
    required UnitModel unit,
    required String gioiTinh,
    required String soDienThoai,
    required String email,
    required Iterable<int>? anhChanDung,
    // --- Các Models 1:1 ---
    required ThongTinSucKhoeModel? sucKhoe, // M03
    required ThongTinThoiQuenModel? thoiQuen, // M08
    required TrangThaiGiaDinhModel? trangThaiGiaDinh, // M09
    required ThongTinCongViecModel? congViec, // M13
    required VoChongConCaiModel? voChongConCai, // M14
    required LichSuGiaDinhDacBietModel? lichSuDacBiet, // M15

    // --- Các Models 1:N ---
    required List<ThanhVienGiaDinhModel> thanhVienGiaDinhList, // M04
    required List<ViPhamPhapLuatModel> viPhamPhapLuatList, // M05
    required List<DiaChiModel> diaChiList, // M06
    required ThongTinHocVanModel? hocVanList, // M07
    required List<ThongTinHinhXamModel> hinhXamList, // M10
    required List<MangXaHoiModel> mangXaHoiList, // M11
    required List<DiNuocNgoaiModel> diNuocNgoaiList, // M12
    required ThongTinCCCDModel? cccd,
    required ThongTinBoSungModel? ttbs,
  }) {
    _repository.createCanBo(
      hoTen: hoTen,
      canBoCode: maSo,
      gioiTinh: gioiTinh,
      ngaySinh: ngaySinh,
      soDienThoai: soDienThoai,
      email: email,
      anhChanDung: anhChanDung,
      unit: unit,
      danToc: 'Kinh', // Giá trị mặc định
      tonGiao: 'Không', // Giá trị mặc định
      trinhDoVanHoa: '12/12', // Giá trị mặc định
      laDangVien: false, // Giá trị mặc định
      laDoanVien: false, // Giá trị mặc định
      ngayVaoDang: null, // Giá trị mặc định
      ngayVaoDoan: null, // Giá trị mặc định
      capUy: '', // Giá trị mặc định
      capBac: '', // Giá trị mặc định
      chucVu: '', // Giá trị mặc định
      cnqs: '', // Giá trị mặc định
      nhapngu: null, // Giá trị mặc định
      xuatNgu: null, // Giá trị mặc định

      // Chuyển tiếp 1:1
      sucKhoe: sucKhoe,
      thoiQuen: thoiQuen,
      trangThaiGiaDinh: trangThaiGiaDinh,
      congViec: congViec,
      voChongConCai: voChongConCai,
      lichSuGiaDinhDacBiet: lichSuDacBiet,

      // Chuyển tiếp 1:N
      thanhVienGiaDinh: thanhVienGiaDinhList,
      viPhamPhapLuat: viPhamPhapLuatList,
      diaChiList: diaChiList,
      hocVan: hocVanList,
      hinhXam: hinhXamList,
      mangXaHoi: mangXaHoiList,
      diNuocNgoai: diNuocNgoaiList,
      cccd: cccd,
      ttbs: ttbs,
    );
  }

  // Phương thức xóa chiến sĩ
  void deleteCanBo(CanBoModel canBo) {
    _repository.deleteCanBoById(canBo.id);
  }

  // --- MỞ RỘNG PHƯƠNG THỨC CẬP NHẬT chiến sĩ (UPDATE) ---
  void updateCanBo({
    required CanBoModel canBo,
    // TODO: Thêm tất cả các trường Primitive cần cập nhật (hoTen, ngaySinh,...)
    String? hoTen,
    String? maSo,
    DateTime? ngaySinh,
    String? gioiTinh,
    String? soDienThoai,
    String? email,
    Iterable<int>? anhChanDung,
    UnitModel? unit,

    // --- Các Models 1:1 ---
    ThongTinSucKhoeModel? sucKhoe, // M03
    ThongTinThoiQuenModel? thoiQuen, // M08
    TrangThaiGiaDinhModel? trangThaiGiaDinh, // M09
    ThongTinCongViecModel? congViec, // M13
    VoChongConCaiModel? voChongConCai, // M14
    LichSuGiaDinhDacBietModel? lichSuDacBiet, // M15

    // --- Các Models 1:N ---
    List<ThanhVienGiaDinhModel>? thanhVienGiaDinhList, // M04
    List<ViPhamPhapLuatModel>? viPhamPhapLuatList, // M05
    List<DiaChiModel>? diaChiList, // M06
    ThongTinHocVanModel? hocVanList, // M07
    List<ThongTinHinhXamModel>? hinhXamList, // M10
    List<MangXaHoiModel>? mangXaHoiList, // M11
    List<DiNuocNgoaiModel>? diNuocNgoaiList, // M12
    ThongTinCCCDModel? cccd,
    ThongTinBoSungModel? ttbs,
  }) {
    _repository.updateCanBo(
      canBo: canBo,
      hoTen: hoTen,
      ngaySinh: ngaySinh,
      gioiTinh: gioiTinh,
      soDienThoai: soDienThoai,
      email: email,
      anhChanDung: anhChanDung,
      unit: unit,

      // Chuyển tiếp 1:1
      sucKhoe: sucKhoe,
      thoiQuen: thoiQuen,
      trangThaiGiaDinh: trangThaiGiaDinh,
      congViec: congViec,
      voChongConCai: voChongConCai,
      lichSuGiaDinhDacBiet: lichSuDacBiet,

      // Chuyển tiếp 1:N
      thanhVienGiaDinh: thanhVienGiaDinhList,
      viPhamPhapLuat: viPhamPhapLuatList,
      diaChiList: diaChiList,
      hocVan: hocVanList,
      hinhXam: hinhXamList,
      mangXaHoi: mangXaHoiList,
      diNuocNgoai: diNuocNgoaiList,
      cccd: cccd,
      ttbs: ttbs,
    );
  }

  // =================================================================
  // PHƯƠNG THỨC CẬP NHẬT CCCD RIÊNG (ĐÃ YÊU CẦU)
  // =================================================================
  /// Cập nhật thông tin CCCD cho một chiến sĩ cụ thể.
  void updateCanBoCccd({
    required CanBoModel canBo,
    required ThongTinCCCDModel cccd,
  }) {
    try {
      // Gọi hàm cập nhật chung trong Repository, chỉ truyền canBo và cccd.
      // Các tham số khác (hoTen, ngaySinh, etc.) sẽ là null, Repository
      // phải được thiết kế để chỉ cập nhật các trường không null.
      _repository.updateCanBo(
        canBo: canBo,
        cccd: cccd,
      );
      print('✅ Đã cập nhật CCCD cho chiến sĩ: ${canBo.hoTen}');
    } catch (e) {
      print('❌ Lỗi cập nhật CCCD cho chiến sĩ ${canBo.hoTen}: $e');
    }
  }
}
