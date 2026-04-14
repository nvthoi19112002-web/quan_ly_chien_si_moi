// lib/data/notifiers/can_bo_detail_form_notifier.dart

import 'package:flutter/foundation.dart'; // SỬ DỤNG ChangeNotifier từ flutter/foundation
import 'package:realm/realm.dart';

//import '../../../data/models/01_can_bo_model.dart';
import '../../../data/models/01_can_bo_model.dart';
import '../../../data/models/02_unit_model.dart';
import '../../../data/models/09_trang_thai_gia_dinh_model.dart';
import '../../../data/models/13_thong_tin_cong_viec_model.dart';
import '../../../data/models/14_vo_chong_con_cai_model.dart';
// Imports tất cả 13 Models phụ
import '../../../data/models/03_thong_tin_suc_khoe_model.dart';
import '../../../data/models/04_thanh_vien_gia_dinh_model.dart';
import '../../../data/models/05_vi_pham_phap_luat_model.dart';
import '../../../data/models/06_dia_chi_model.dart';
import '../../../data/models/07_thong_tin_hoc_van_model.dart';
import '../../../data/models/08_thong_tin_thoi_quen_model.dart';
import '../../../data/models/10_thong_tin_hinh_xam_model.dart';
import '../../../data/models/11_mang_xa_hoi_model.dart';
import '../../../data/models/12_di_nuoc_ngoai_model.dart';
import '../../../data/models/15_lich_su_gia_dinh_dac_biet_model.dart';
import '../../../data/models/16_thong_tin_cccd_model.dart';
import '../../../data/models/17_thong_tin_bo_sung_model.dart';
import '../../../data/models/commune_model.dart';
import '../../../data/models/old_address_models.dart';
import '../../../data/models/province_model.dart';
import '../../../utils/address/address_service.dart';
import '../../../utils/address/old_address_service.dart';
import '../../../utils/enums/address_type_enum.dart';

// Lớp này quản lý TRẠNG THÁI TẠM THỜI CỦA FORM CHI TIẾT
class CanBoDetailFormNotifier extends ChangeNotifier {
  late final CanBoModel? _initialCanBo;
  CanBoModel? get initialCanBo => _initialCanBo;
  // Constructor nhận vào CanBoModel ban đầu (có thể null nếu tạo mới)
  CanBoDetailFormNotifier({CanBoModel? initialCanBo}) {
    _initialCanBo = initialCanBo;
    // Nếu initialCanBo không null, khởi tạo các fields từ nó
    if (initialCanBo != null) {
      _canBoCode = initialCanBo.canBoCode;
      _hoTen = initialCanBo.hoTen;
      _gioiTinh = initialCanBo.gioiTinh;
      _ngaySinh = initialCanBo.ngaySinh;
      _soDienThoai = initialCanBo.soDienThoai;
      _email = initialCanBo.email;
      _anhChanDung = initialCanBo.anhChanDung;

      // Khởi tạo các fields 1:1
      _voChongConCai = initialCanBo.voChongConCai;
      _trangThaiGiaDinh = initialCanBo.trangThaiGiaDinh;
      _thongTinHocVan = initialCanBo.hocVan;
      _thongTinThoiQuen = initialCanBo.thoiQuen;
      _thongTinCongViec = initialCanBo.congViec;
      _thongTinSucKhoe = initialCanBo.sucKhoe;
      _viPhamPhapLuat = initialCanBo.viPhamPhapLuat;
      _cccd = initialCanBo.cccd;
      _lichSuGiaDinhDacBiet = initialCanBo.lichSuGiaDinhDacBiet;

      // Khởi tạo các fields 1:N List
      _thanhVienGiaDinhList = initialCanBo.thanhVienGiaDinh;
      _diaChiModel = initialCanBo.diaChiList;
      _viPhamPhapLuatList = initialCanBo.viPhamPhapLuat;
      _thongTinHinhXam = initialCanBo.hinhXam;
      _mangXaHoi = initialCanBo.mangXaHoi;
      _diNuocNgoaiList = initialCanBo.diNuocNgoai;
      _thongTinBoSung = initialCanBo.thongTinBoSung;
    }
  }

  // ====================================================================
  // I. FIELDS PRIMITIVE CỦA CANBO MODEL (Model 01)
  // ====================================================================
  String? _canBoCode;
  String? _hoTen;
  String? _gioiTinh;
  DateTime? _ngaySinh;
  String? _soDienThoai;
  String? _email;
  String? _danToc;

  String? _tonGiao;
  String? _trinhDoVanHoa;
  bool? _laDangVien;
  bool? _laDoanVien;
  String? _capUy;
  DateTime? _ngayVaoDang;
  DateTime? _ngayVaoDoan;
  String? _capBac;
  String? _chucVu;
  String? _cnqs;
  DateTime? _ngayNhapNgu;
  DateTime? _ngayXuatNgu;
  ThongTinCCCDModel? _cccd;

  // Ảnh chân dung lưu dưới dạng List<int> (bytes)
  // Khởi tạo rỗng để tránh null
  List<int> _anhChanDung = [];
  ThongTinBoSungModel? _thongTinBoSung;
  ThongTinBoSungModel? get thongTinBoSung => _thongTinBoSung;
  set thongTinBoSung(ThongTinBoSungModel? data) {
    _thongTinBoSung = data;
    notifyListeners();
  }

  void updateThongTinBoSungField({
    bool? phucVuLauDai,
    String? moTaNguyenVongLauDai,
    bool? coNguoiYeu,
    String? hoTenNguoiYeu,
    DateTime? ngaySinhNguoiYeu,
    String? sdtNguoiYeu,
    bool? thamGiaBangNhomToiPham,
    bool? laQuanNhanTaoNguonDiaPhuong,
  }) {
    if (_thongTinBoSung == null) return;

    // Cần đảm bảo NguoiYeuModel tồn tại nếu coNguoiYeu là true và đang cập nhật thông tin người yêu
    NguoiYeuModel? currentNguoiYeu = _thongTinBoSung!.nguoiYeu;

    // Nếu có thông tin người yêu mới VÀ chưa tồn tại, khởi tạo.
    if ((coNguoiYeu == true || currentNguoiYeu != null) &&
        currentNguoiYeu == null) {
      currentNguoiYeu = NguoiYeuModel(ObjectId());
    }

    // 1. Cập nhật NguoiYeuModel
    if (currentNguoiYeu != null) {
      currentNguoiYeu = currentNguoiYeu.copyWith(
        hoTen: hoTenNguoiYeu,
        ngaySinh: ngaySinhNguoiYeu,
        soDienThoai: sdtNguoiYeu,
      );
    }

    // 2. Cập nhật ThongTinBoSungModel
    _thongTinBoSung = _thongTinBoSung!.copyWith(
      phucVuLauDai: phucVuLauDai,
      moTaNguyenVongLauDai: moTaNguyenVongLauDai,
      coNguoiYeu: coNguoiYeu,
      thamGiaBangNhomToiPham: thamGiaBangNhomToiPham,
      laQuanNhanTaoNguonDiaPhuong: laQuanNhanTaoNguonDiaPhuong,

      // Xử lý logic người yêu
      nguoiYeu: coNguoiYeu == true ? currentNguoiYeu : null,
    );

    notifyListeners();
  }

  // Các hàm tiện lợi cho form (sử dụng setters bên trên)
  void updatePhucVuLauDai(bool? value, {String? moTa}) {
    updateThongTinBoSungField(
        phucVuLauDai: value,
        moTaNguyenVongLauDai: moTa ??
            (value == false ? null : _thongTinBoSung?.moTaNguyenVongLauDai));
  }

  void updateCoNguoiYeu(bool? value) {
    updateThongTinBoSungField(coNguoiYeu: value);
  }

  void updateNguoiYeu({String? hoTen, DateTime? ngaySinh, String? sdt}) {
    updateThongTinBoSungField(
        coNguoiYeu:
            _thongTinBoSung?.coNguoiYeu, // Giữ nguyên trạng thái Có/Không
        hoTenNguoiYeu: hoTen,
        ngaySinhNguoiYeu: ngaySinh,
        sdtNguoiYeu: sdt);
  }

  void updateThamGiaBangNhom(bool? value) {
    updateThongTinBoSungField(thamGiaBangNhomToiPham: value);
  }

  void updateLaQuanNhanTaoNguon(bool? value) {
    updateThongTinBoSungField(laQuanNhanTaoNguonDiaPhuong: value);
  }

  String? get canBoCode => _canBoCode;
  set canBoCode(String? val) {
    _canBoCode = val;
    notifyListeners();
  }

  String? get hoTen => _hoTen;
  set hoTen(String? val) {
    _hoTen = val;
    notifyListeners();
  }

  String? get gioiTinh => _gioiTinh;
  set gioiTinh(String? val) {
    _gioiTinh = val;
    notifyListeners();
  }

  DateTime? get ngaySinh => _ngaySinh;
  set ngaySinh(DateTime? val) {
    _ngaySinh = val;
    notifyListeners();
  }

  String? get soDienThoai => _soDienThoai;
  set soDienThoai(String? val) {
    _soDienThoai = val;
    notifyListeners();
  }

  String? get email => _email;
  set email(String? val) {
    _email = val;
    notifyListeners();
  }

  String? get danToc => _danToc;
  set danToc(String? val) {
    _danToc = val;
    notifyListeners();
  }

  String? get tonGiao => _tonGiao;
  set tonGiao(String? val) {
    _tonGiao = val;
    notifyListeners();
  }

  String? get trinhDoVanHoa => _trinhDoVanHoa;
  set trinhDoVanHoa(String? val) {
    _trinhDoVanHoa = val;
    notifyListeners();
  }

  bool? get laDangVien => _laDangVien;
  set laDangVien(bool? val) {
    _laDangVien = val;
    notifyListeners();
  }

  bool? get laDoanVien => _laDoanVien;
  set laDoanVien(bool? val) {
    _laDoanVien = val;
    notifyListeners();
  }

  String? get capUy => _capUy;
  set capUy(String? val) {
    _capUy = val;
    notifyListeners();
  }

  DateTime? get ngayVaoDang => _ngayVaoDang;
  set ngayVaoDang(DateTime? val) {
    _ngayVaoDang = val;
    notifyListeners();
  }

  DateTime? get ngayVaoDoan => _ngayVaoDoan;
  set ngayVaoDoan(DateTime? val) {
    _ngayVaoDoan = val;
    notifyListeners();
  }

  String? get capBac => _capBac;
  set capBac(String? val) {
    _capBac = val;
    notifyListeners();
  }

  String? get chucVu => _chucVu;
  set chucVu(String? val) {
    _chucVu = val;
    notifyListeners();
  }

  String? get cnqs => _cnqs;
  set cnqs(String? val) {
    _cnqs = val;
    notifyListeners();
  }

  DateTime? get ngayNhapNgu => _ngayNhapNgu;
  set ngayNhapNgu(DateTime? val) {
    _ngayNhapNgu = val;
    notifyListeners();
  }

  DateTime? get ngayXuatNgu => _ngayXuatNgu;
  set ngayXuatNgu(DateTime? val) {
    _ngayXuatNgu = val;
    notifyListeners();
  }

  List<int> get anhChanDung => _anhChanDung;
  set anhChanDung(List<int> val) {
    _anhChanDung = val;
    notifyListeners();
  }

  // Các fields 1:1 (Giả định đã khởi tạo trong constructor)
  VoChongConCaiModel? _voChongConCai;

  TrangThaiGiaDinhModel? _trangThaiGiaDinh;
  // ... (Tất cả các fields 1:1 khác)

  // Các fields 1:N List (Giả định đã khởi tạo trong constructor)
  List<ThanhVienGiaDinhModel> _thanhVienGiaDinhList = [];

  ThongTinSucKhoeModel? _thongTinSucKhoe;

  List<ViPhamPhapLuatModel>? _viPhamPhapLuat;

  List<DiaChiModel>? _diaChiModel;
  // ... (Tất cả các List 1:N khác)

  // ====================================================================
  // 🔑 Getters và Setters (SỬ DỤNG notifyListeners())
  // ====================================================================

  // Ví dụ cho Model 14 (VoChongConCai)
  VoChongConCaiModel? get voChongConCai => _voChongConCai;
  set voChongConCai(VoChongConCaiModel? data) {
    _voChongConCai = data;
    notifyListeners(); // ✅ ĐÃ ĐƯỢC ĐỊNH NGHĨA KHI DÙNG ChangeNotifier
  }

  // Ví dụ cho Model 04 (ThanhVienGiaDinhList)
  List<ThanhVienGiaDinhModel> get thanhVienGiaDinhList => _thanhVienGiaDinhList;
  set thanhVienGiaDinhList(List<ThanhVienGiaDinhModel> list) {
    _thanhVienGiaDinhList = list;
    notifyListeners();
  }

  // ... (Áp dụng cấu trúc getter/setter tương tự cho 11 Models còn lại)
  ThongTinSucKhoeModel? get thongTinSucKhoe => _thongTinSucKhoe;
  set thongTinSucKhoe(ThongTinSucKhoeModel? data) {
    _thongTinSucKhoe = data;
    notifyListeners();
  }

  List<ViPhamPhapLuatModel>? get viPhamPhapLuat => _viPhamPhapLuat;
  set viPhamPhapLuat(List<ViPhamPhapLuatModel>? list) {
    _viPhamPhapLuat = list;
    notifyListeners();
  }

  List<DiaChiModel>? get diaChiModel => _diaChiModel;
  set diaChiModel(List<DiaChiModel>? list) {
    _diaChiModel = list;
    notifyListeners();
  }

  TrangThaiGiaDinhModel? get trangThaiGiaDinh => _trangThaiGiaDinh;
  set trangThaiGiaDinh(TrangThaiGiaDinhModel? data) {
    _trangThaiGiaDinh = data;
    notifyListeners();
  }

  ThongTinHocVanModel? _thongTinHocVan;
  ThongTinHocVanModel? get thongTinHocVan => _thongTinHocVan;
  set thongTinHocVan(ThongTinHocVanModel? data) {
    _thongTinHocVan = data;
    notifyListeners();
  }

  ThongTinThoiQuenModel? _thongTinThoiQuen;
  ThongTinThoiQuenModel? get thongTinThoiQuen => _thongTinThoiQuen;
  set thongTinThoiQuen(ThongTinThoiQuenModel? data) {
    _thongTinThoiQuen = data;
    notifyListeners();
  }

  ThongTinCongViecModel? _thongTinCongViec;
  ThongTinCongViecModel? get thongTinCongViec => _thongTinCongViec;
  set thongTinCongViec(ThongTinCongViecModel? data) {
    _thongTinCongViec = data;
    notifyListeners();
  }

  List<ViPhamPhapLuatModel>? _viPhamPhapLuatList = [];
  List<ViPhamPhapLuatModel>? get viPhamPhapLuatList => _viPhamPhapLuatList;
  set viPhamPhapLuatList(List<ViPhamPhapLuatModel>? list) {
    _viPhamPhapLuatList = list;
    notifyListeners();
  }

  List<ThongTinHinhXamModel>? _thongTinHinhXam = [];
  List<ThongTinHinhXamModel>? get thongTinHinhXam => _thongTinHinhXam;
  set thongTinHinhXam(List<ThongTinHinhXamModel>? list) {
    _thongTinHinhXam = list;
    notifyListeners();
  }

  List<MangXaHoiModel>? _mangXaHoi = [];
  List<MangXaHoiModel>? get mangXaHoi => _mangXaHoi;
  set mangXaHoi(List<MangXaHoiModel>? list) {
    _mangXaHoi = list;
    notifyListeners();
  }

  List<DiNuocNgoaiModel>? _diNuocNgoaiList = [];
  List<DiNuocNgoaiModel>? get diNuocNgoaiList => _diNuocNgoaiList;
  set diNuocNgoaiList(List<DiNuocNgoaiModel>? list) {
    _diNuocNgoaiList = list;
    notifyListeners();
  }

  LichSuGiaDinhDacBietModel? _lichSuGiaDinhDacBiet;
  LichSuGiaDinhDacBietModel? get lichSuGiaDinhDacBiet => _lichSuGiaDinhDacBiet;

  ThongTinCCCDModel? get cccd => _cccd;
  set cccd(ThongTinCCCDModel? data) {
    _cccd = data;
    notifyListeners();
  }

  set lichSuGiaDinhDacBiet(LichSuGiaDinhDacBietModel? data) {
    _lichSuGiaDinhDacBiet = data;
    notifyListeners();
  }
  // ... (Tiếp tục cho các Models còn lại)
  // ====================================================================

  // ==========================================================
  // HÀM CẬP NHẬT THÔNG TIN CCCD (SỬ DỤNG COPYWITH)
  // ==========================================================
  void updateCccdField({
    String? soCCCD,
    DateTime? ngayCap,
    String? noiCap,
    DateTime? hanSuDung,
    List<int>? anhMatTruoc, // Sử dụng List<int> để tương thích với ImagePicker
    List<int>? anhMatSau,
  }) {
    _cccd ??= ThongTinCCCDModel(ObjectId());
    // 1. Tạo một bản sao mới (immutable update) của ThongTinCCCDModel
    _cccd = _cccd!.copyWith(
      soCCCD: soCCCD,
      ngayCap: ngayCap,
      noiCap: noiCap,
      hanSuDung: hanSuDung,
      // Truyền List<int> (Iterable<int>) vào copyWith
      // RealmList sẽ được khởi tạo lại bên trong copyWith extension
      anhMatTruoc: anhMatTruoc,
      anhMatSau: anhMatSau,
    );

    // 2. Thông báo cho tất cả Consumer (UI) biết dữ liệu đã thay đổi
    notifyListeners();
  }

  CanBoModel toCanBoModel(UnitModel? unit) {
    // 1. Xác định ID: Giữ lại ID cũ nếu là cập nhật, nếu không thì tạo ID mới.
    // Nếu _initialCanBo là null, ta tạo một ObjectId mới.
    // Nếu _initialCanBo không null, ta tái sử dụng ID của nó.
    final ObjectId id = _initialCanBo?.id ?? ObjectId();

    // 3. Xây dựng đối tượng CanBoModel chính
    return CanBoModel(
      id,
      unit: unit,

      // =========================================================
      // I. Primitive Fields (Các trường cơ bản)
      // =========================================================
      _canBoCode ??
          'Không xác định', // Cần xử lý giá trị mặc định cho trường BẮT BUỘC
      _hoTen ?? '',
      _gioiTinh ?? '',
      _ngaySinh ?? DateTime.now(),
      _soDienThoai ?? '',
      _email ?? '',
      danToc: _danToc,
      tonGiao: _tonGiao,
      trinhDoVanHoa: _trinhDoVanHoa,
      laDangVien: _laDangVien ?? false,
      laDoanVien: _laDoanVien ?? false,
      capUy: _capUy,
      ngayVaoDang: _ngayVaoDang,
      ngayVaoDoan: _ngayVaoDoan,
      capBac: _capBac,
      chucVu: _chucVu,
      cnqs: _cnqs,
      nhapngu: _ngayNhapNgu,
      xuatNgu: _ngayXuatNgu,
      anhChanDung: anhChanDung, // Ảnh là List<int>

      // =========================================================
      // II. Fields 1:1 (Models phụ)
      // =========================================================
      cccd: _cccd,
      voChongConCai: _voChongConCai,
      trangThaiGiaDinh: _trangThaiGiaDinh,
      hocVan: _thongTinHocVan,
      thoiQuen: _thongTinThoiQuen,
      congViec: _thongTinCongViec,
      sucKhoe: _thongTinSucKhoe,
      lichSuGiaDinhDacBiet: _lichSuGiaDinhDacBiet,

      // =========================================================
      // III. Fields 1:N (RealmLists)
      // =========================================================
      thanhVienGiaDinh: thanhVienGiaDinhList,
      diaChiList: diaChiModel ?? [],
      viPhamPhapLuat: viPhamPhapLuatList ?? [],
      hinhXam: thongTinHinhXam ?? [],
      mangXaHoi: mangXaHoi ?? [],
      diNuocNgoai: diNuocNgoaiList ?? [],
    );
  }

  void updateFromCccdScan(Map<String, dynamic> cccdData) {
    _hoTen = cccdData['HoTen'];

    _ngaySinh = cccdData['NgaySinh'];
    _gioiTinh = cccdData['GioiTinh'];
    String queQuan = cccdData['DiaChi'];
    DateTime? cccdExpireDate = calculateCccdExpiryDate(
        birthDate: cccdData['NgaySinh'], issueDate: cccdData['NgayCap']);
    updateCccdField(
        soCCCD: cccdData['SoCCCD'],
        ngayCap: cccdData['NgayCap'],
        hanSuDung: cccdExpireDate);
    // Khai báo các biến và khởi tạo giá trị
    String tinhCode = '';
    String tinhName = '';
    String xaCode = '';
    String xaName = '';
    CommuneModel? xa;
    ProvinceModel? tinh;

// ----------------------------------------------------
// 1. THỬ PHƯƠNG ÁN A: Tách và Tra cứu theo Format MỚI (Tinh gọn, không có Huyện)
// ----------------------------------------------------
    Map<String, String> addressNewFormat = _splitAddressNew(queQuan);
    final String? tinhNameNew = addressNewFormat['tinh'];
    final String? xaNameNew = addressNewFormat['xa'];
    String? thon = addressNewFormat['thon'];

    if (tinhNameNew != null) {
      tinh = addressService.findProvinceByName(tinhNameNew);
      if (tinh != null && xaNameNew != null) {
        // Tra cứu Xã/Phường mới theo tên và code Tỉnh mới
        xa = addressService.getCommuneByName(xaNameNew, tinh.code);

        // Nếu tìm thấy Tỉnh VÀ Xã theo format mới
        if (xa != null) {
          tinhCode = tinh.code;
          tinhName = tinh.name;
          xaCode = xa.code;
          xaName = xa.name;
        }
      }
    }

// ----------------------------------------------------
// 2. THỬ PHƯƠNG ÁN B (FALLBACK): Tách theo Format CŨ và Chuyển đổi
// (Chỉ chạy nếu tra cứu ở Bước 1 thất bại - nghĩa là xa == null)
// ----------------------------------------------------
    if (xa == null) {
      // Tách chuỗi địa chỉ theo format cũ (4 phần: Tỉnh, Huyện, Xã, Thôn)
      Map<String, String> addressOldFormat = _splitAddressOld(queQuan);

      final String? tinhNameOld = addressOldFormat['tinh'];
      final String? huyenNameOld = addressOldFormat['huyen'];
      final String? xaNameOld = addressOldFormat['xa'];
      thon = addressOldFormat['thon'];

      if (tinhNameOld != null && huyenNameOld != null && xaNameOld != null) {
        // 2a. SỬ DỤNG OLD SERVICE: Tra cứu code cũ từ tên
        // Lấy Code Tỉnh cũ
        final ProvinceOldModel? tinhOld =
            oldAddressService.findProvinceByName(tinhNameOld);

        if (tinhOld != null) {
          // Lấy Code Huyện cũ
          final DistrictOldModel? huyenOld =
              oldAddressService.findDistrictByName(huyenNameOld, tinhOld.code);

          if (huyenOld != null) {
            // Lấy Code Xã cũ (xa_code_old cần thiết cho Mapping)
            final WardOldModel? xaOld =
                oldAddressService.findWardByName(xaNameOld, tinhOld.code);

            if (xaOld != null) {
              final String oldWardId = xaOld.code;

              // 2b. Sử dụng Service Mapping để chuyển đổi sang địa chỉ mới tinh gọn
              final newAddressData = addressService.getNewAddress(oldWardId);

              if (newAddressData != null) {
                // Mapping thành công, lấy thông tin địa chỉ mới
                tinhName = newAddressData['city_name_new']!;
                tinhCode = newAddressData['city_id_new']!;
                xaName = newAddressData['ward_name_new']!;
                xaCode = newAddressData['ward_id_new']!;

                // Tìm lại đối tượng ProvinceModel mới để kiểm tra tính toàn vẹn (Tùy chọn)
                tinh = addressService.findProvinceByName(tinhName);
              }
            }
          }
        }
      }
    }

// ----------------------------------------------------
// 3. XỬ LÝ VÀ CẬP NHẬT MODEL (Không đổi)
// ----------------------------------------------------
    print('Scanned address: $tinhCode: $tinhName, $xaCode: $xaName');

// Kiểm tra: Chỉ thực hiện lưu nếu tìm thấy Mã Tỉnh (qua A hoặc B)
    if (tinhCode.isNotEmpty) {
      final newAddress = DiaChiModel(
        // ... (Tạo newAddress và gán giá trị tinhName, tinhCode, xaName, xaCode) ...
        ObjectId(),
        loaiDiaChi: AddressType.thuongTru.value,
        tinhName: tinhName,
        tinhCode: tinhCode,
        // Lưu ý: Trường Huyện/Quận sẽ là rỗng/null do format mới tinh gọn
        xaName: xaName,
        xaCode: xaCode,
        thon: thon, // Sử dụng thon đã trích xuất
      );
      _processAndSetAddress(newAddress);
    }
  }

  /// Hàm phụ trợ để xử lý việc thêm/cập nhật địa chỉ vào list DiaChiModel
  void _processAndSetAddress(DiaChiModel newAddress) {
    const targetType = AddressType.thuongTru;

    List<DiaChiModel> currentList = diaChiModel ?? [];
    List<DiaChiModel> updatedList = List.from(currentList); // Tạo bản sao mới

    // Loại bỏ địa chỉ Thường trú cũ nếu có
    updatedList
        .removeWhere((dc) => dc.loaiDiaChi?.toAddressType() == targetType);

    // Thêm địa chỉ mới (Thường trú)
    updatedList.add(newAddress);

    // Kích hoạt setter (thay đổi tham chiếu)
    diaChiModel = updatedList;

    // Gọi notifyListeners() (Quan trọng)
    notifyListeners();
  }

  DateTime? calculateCccdExpiryDate({
    required DateTime birthDate,
    required DateTime issueDate,
  }) {
    // Tính tuổi của công dân tại thời điểm cấp thẻ (dùng năm sinh để tính tuổi tròn)
    final yearOfIssue = issueDate.year;
    final yearOfBirth = birthDate.year;
    final ageAtIssue = yearOfIssue - yearOfBirth;

    // Lấy ngày, tháng sinh để dùng cho việc tính mốc 14, 25, 40, 60 tuổi
    final birthMonth = birthDate.month;
    final birthDay = birthDate.day;

    // --- QUY ĐỊNH VỀ THỜI HẠN SỬ DỤNG (THEO LUẬT CĂN CƯỚC MỚI NHẤT) ---

    // 1. Thẻ được cấp trước khi đủ 12 tuổi thì thời hạn sử dụng của thẻ là khi đủ 14 tuổi.
    if (ageAtIssue < 12) {
      return DateTime(yearOfBirth + 14, birthMonth, birthDay);
    }

    // 2. Thẻ được cấp từ khi đủ 12 tuổi - 14 tuổi thì thời hạn sử dụng của thẻ là khi đủ 25 tuổi.
    if (ageAtIssue >= 12 && ageAtIssue <= 14) {
      return DateTime(yearOfBirth + 25, birthMonth, birthDay);
    }

    // 3. Thẻ được cấp từ khi đủ 23 tuổi - 25 tuổi thì thời hạn sử dụng của thẻ là khi đủ 40 tuổi.
    if (ageAtIssue >= 23 && ageAtIssue <= 25) {
      return DateTime(yearOfBirth + 40, birthMonth, birthDay);
    }

    // 4. Thẻ được cấp từ khi đủ 38 tuổi - 40 tuổi sẽ hết hạn vào năm 60 tuổi.
    if (ageAtIssue >= 38 && ageAtIssue <= 40) {
      return DateTime(yearOfBirth + 60, birthMonth, birthDay);
    }

    // 5. Thẻ được cấp từ khi đủ 58 tuổi trở đi sẽ được sử dụng cho đến khi người đó chết (vô thời hạn).
    if (ageAtIssue >= 58) {
      return null; // Vô thời hạn
    }

    // --- CÁC KHOẢNG TUỔI CÒN LẠI (GIỮ NGUYÊN HẠN SỬ DỤNG) ---
    // Các trường hợp không thuộc mốc đổi thẻ (15-22, 26-37, 41-57) sẽ giữ nguyên
    // ngày hết hạn 25, 40 hoặc 60 tuổi tính từ ngày sinh đã được ghi trên thẻ.

    // Mốc 1: Cấp sau 14 tuổi, Hết hạn 25 tuổi
    if (ageAtIssue > 14 && ageAtIssue < 23) {
      return DateTime(yearOfBirth + 25, birthMonth, birthDay);
    }

    // Mốc 2: Cấp sau 25 tuổi, Hết hạn 40 tuổi
    if (ageAtIssue > 25 && ageAtIssue < 38) {
      return DateTime(yearOfBirth + 40, birthMonth, birthDay);
    }

    // Mốc 3: Cấp sau 40 tuổi, Hết hạn 60 tuổi
    if (ageAtIssue > 40 && ageAtIssue < 58) {
      return DateTime(yearOfBirth + 60, birthMonth, birthDay);
    }

    // Trường hợp không xác định (ví dụ: tuổi âm, ngày cấp/ngày sinh không hợp lệ)
    return null;
  }

  /// Phân tách chuỗi địa chỉ thành Thôn, Xã, Huyện, Tỉnh dựa trên dấu phẩy.
  Map<String, String> _splitAddress(String fullAddress) {
    final Map<String, String> result = {
      'tinh': '',
      'huyen': '',
      'xa': '',
      'thon': '',
    };

    // Loại bỏ các ký tự thừa và chuẩn hóa dấu phẩy (nếu có dấu chấm phẩy)
    final cleanedAddress = fullAddress.replaceAll(';', ',').trim();

    // Tách chuỗi dựa trên dấu phẩy
    final parts = cleanedAddress.split(',');

    // Loại bỏ khoảng trắng ở đầu/cuối mỗi phần tử
    final trimmedParts = parts
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList()
        .reversed
        .toList();
    // Bây giờ: [Tỉnh, Huyện, Xã, Thôn/Số nhà] (Đã đảo ngược)

    if (trimmedParts.isEmpty) return result;

    // 1. Tỉnh/Thành phố (Phần tử đầu tiên - ở cuối chuỗi gốc)
    result['tinh'] = trimmedParts.removeAt(0);

    // 2. Huyện/Quận (Phần tử thứ hai - kế cuối chuỗi gốc)
    if (trimmedParts.isNotEmpty) {
      result['huyen'] = trimmedParts.removeAt(0);
    }

    // 3. Xã/Phường/Thị trấn (Phần tử thứ ba - trước kế cuối chuỗi gốc)
    if (trimmedParts.isNotEmpty) {
      result['xa'] = trimmedParts.removeAt(0);
    }

    // 4. Thôn/Số nhà (Các phần còn lại)
    // Các phần còn lại (nếu có) là Thôn/Số nhà/Đường...
    if (trimmedParts.isNotEmpty) {
      // Nối các phần còn lại bằng dấu phẩy
      result['thon'] = trimmedParts.reversed.join(', ');
    }

    return result;
  }

  Map<String, String> _splitAddressNew(String fullAddress) {
    final Map<String, String> result = {
      'tinh': '',
      'xa': '',
      'thon':
          '', // Bao gồm luôn Huyện/Quận nếu có, vì format mới không phân biệt
    };

    final cleanedAddress = fullAddress.replaceAll(';', ',').trim();
    final parts = cleanedAddress.split(',');

    // Loại bỏ khoảng trắng và đảo ngược thứ tự: [Tỉnh, Xã, Thôn/Số nhà]
    final trimmedParts = parts
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList()
        .reversed
        .toList();

    if (trimmedParts.isEmpty) return result;

    // 1. Tỉnh/Thành phố
    result['tinh'] = trimmedParts.removeAt(0);

    // 2. Xã/Phường/Thị trấn
    if (trimmedParts.isNotEmpty) {
      result['xa'] = trimmedParts.removeAt(0);
    }

    // 3. Thôn/Số nhà (Các phần còn lại)
    if (trimmedParts.isNotEmpty) {
      // Nối các phần còn lại bằng dấu phẩy
      result['thon'] = trimmedParts.reversed.join(', ');
    }

    return result;
  }

  Map<String, String> _splitAddressOld(String fullAddress) {
    final Map<String, String> result = {
      'tinh': '',
      'huyen': '',
      'xa': '',
      'thon': '',
    };

    final cleanedAddress = fullAddress.replaceAll(';', ',').trim();
    final parts = cleanedAddress.split(',');

    // Loại bỏ khoảng trắng và đảo ngược thứ tự: [Tỉnh, Huyện, Xã, Thôn/Số nhà]
    final trimmedParts = parts
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList()
        .reversed
        .toList();

    if (trimmedParts.isEmpty) return result;

    // 1. Tỉnh/Thành phố
    result['tinh'] = trimmedParts.removeAt(0);

    // 2. Huyện/Quận
    if (trimmedParts.isNotEmpty) {
      result['huyen'] = trimmedParts.removeAt(0);
    }

    // 3. Xã/Phường/Thị trấn
    if (trimmedParts.isNotEmpty) {
      result['xa'] = trimmedParts.removeAt(0);
    }

    // 4. Thôn/Số nhà (Các phần còn lại)
    if (trimmedParts.isNotEmpty) {
      // Nối các phần còn lại bằng dấu phẩy
      result['thon'] = trimmedParts.reversed.join(', ');
    }

    return result;
  }
}
