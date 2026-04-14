// lib/data/repositories/can_bo_repository.dart

import 'package:quan_ly_chien_si_moi/data/models/16_thong_tin_cccd_model.dart';
import 'package:realm/realm.dart';
// Import Service và Model đã được gen (.realm.dart)
import '../../core/accessors/unit_accessor.dart';
import '../../utils/database/realm_service.dart';
import '../models/01_can_bo_model.dart';
import '../models/02_unit_model.dart';
import '../models/03_thong_tin_suc_khoe_model.dart';
import '../models/04_thanh_vien_gia_dinh_model.dart';
import '../models/05_vi_pham_phap_luat_model.dart';
import '../models/06_dia_chi_model.dart';
import '../models/07_thong_tin_hoc_van_model.dart';
import '../models/08_thong_tin_thoi_quen_model.dart';
import '../models/09_trang_thai_gia_dinh_model.dart';
import '../models/10_thong_tin_hinh_xam_model.dart';
import '../models/11_mang_xa_hoi_model.dart';
import '../models/12_di_nuoc_ngoai_model.dart';
import '../models/13_thong_tin_cong_viec_model.dart';
import '../models/14_vo_chong_con_cai_model.dart';
import '../models/15_lich_su_gia_dinh_dac_biet_model.dart';
import '../models/17_thong_tin_bo_sung_model.dart';

class CanBoRepository {
  final RealmService _realmService;

  CanBoRepository(this._realmService);

  Realm get _realm => _realmService.realm; // Tiện ích truy cập nhanh

  void createCanBoByObject(CanBoModel? canBo) {
    if (canBo != null) {
      UnitModel? currentUnit = UnitAccessor.currentUnit;
      canBo.unit = _realm.find<UnitModel>(currentUnit?.id);
      if (currentUnit == null) {
        print('Không thể xác định Unit từ UI Desktop.');
      }
      _realm.write(() {
        _realm.add(canBo);
      });
    }
  }

  // --- CREATE ---
  void createCanBo({
    // Trường cơ bản
    required String hoTen,
    required String canBoCode,
    required String gioiTinh,
    required DateTime ngaySinh,
    required String soDienThoai,
    required String email,
    required Iterable<int>? anhChanDung,
    required String? danToc,
    required String? tonGiao,
    required String? trinhDoVanHoa,
    required bool? laDangVien,
    required String? capUy,
    required bool? laDoanVien,
    required DateTime? ngayVaoDang,
    required DateTime? ngayVaoDoan,
    required String? capBac,
    required String? chucVu,
    required String? cnqs,
    required DateTime? nhapngu,
    required DateTime? xuatNgu,

    // Quan hệ 1:1/N:1 (Sử dụng tên lớp công khai)
    required UnitModel unit, // Bắt buộc phải có đơn vị
    ThongTinSucKhoeModel? sucKhoe,
    List<DiaChiModel>? diaChiList,
    ThongTinHocVanModel? hocVan,
    ThongTinThoiQuenModel? thoiQuen,
    TrangThaiGiaDinhModel? trangThaiGiaDinh,
    List<ThongTinHinhXamModel>? hinhXam,
    List<MangXaHoiModel>? mangXaHoi,
    ThongTinCongViecModel? congViec,

    // Quan hệ 1:N List (Mặc định là List rỗng nếu không truyền)
    List<ThanhVienGiaDinhModel>? thanhVienGiaDinh,
    List<ViPhamPhapLuatModel>? viPhamPhapLuat,
    List<DiNuocNgoaiModel>? diNuocNgoai,
    VoChongConCaiModel? voChongConCai,
    LichSuGiaDinhDacBietModel? lichSuGiaDinhDacBiet,
    ThongTinCCCDModel? cccd,
    ThongTinBoSungModel? ttbs,
  }) {
    _realm.write(() {
      _realm.add(CanBoModel(
        ObjectId(),
        // Trường cơ bản
        canBoCode,
        hoTen,
        gioiTinh,
        ngaySinh,
        soDienThoai,
        email,
        anhChanDung: anhChanDung ?? [],

        // Quan hệ 1:1/N:1
        unit: unit,
        danToc: danToc,
        tonGiao: tonGiao,
        trinhDoVanHoa: trinhDoVanHoa,
        laDangVien: laDangVien,
        capUy: capUy,
        laDoanVien: laDoanVien,
        ngayVaoDang: ngayVaoDang,
        ngayVaoDoan: ngayVaoDoan,
        capBac: capBac,
        chucVu: chucVu,
        cnqs: cnqs,
        nhapngu: nhapngu,
        xuatNgu: xuatNgu,
        sucKhoe: sucKhoe,
        diaChiList: diaChiList ?? [],
        hocVan: hocVan,
        thoiQuen: thoiQuen,
        trangThaiGiaDinh: trangThaiGiaDinh,
        hinhXam: hinhXam ?? [],
        mangXaHoi: mangXaHoi ?? [],
        congViec: congViec,

        // Quan hệ 1:N List: Thêm vào danh sách (hoặc truyền List rỗng)
        thanhVienGiaDinh: thanhVienGiaDinh ?? [],
        viPhamPhapLuat: viPhamPhapLuat ?? [],
        diNuocNgoai: diNuocNgoai ?? [],
        voChongConCai: voChongConCai,
        lichSuGiaDinhDacBiet: lichSuGiaDinhDacBiet,
        thongTinBoSung: ttbs,
      ));
    });
  }

// Hoặc nếu bạn chỉ muốn lấy tất cả chiến sĩ:
  RealmResults<CanBoModel> getAllCanBos() {
    // 1. Lấy tất cả
    final results = _realm.all<CanBoModel>();
    return results;
  }

  // Lấy chiến sĩ theo Mã Số (vì canBoCode là Indexed)
  CanBoModel? getCanBoByCode(String code) {
    return _realm.query<CanBoModel>('canBoCode == \$0', [code]).firstOrNull;
  }

  List<CanBoModel> getAllCanBo() {
    // Trả về danh sách CanBoModel từ Realm
    return _realm.all<CanBoModel>().toList();
  }

  // --- UPDATE ---
  // Cập nhật thông tin cơ bản
  void updateCanBoInfo(CanBoModel canBo,
      {String? email, String? soDienThoai, UnitModel? newUnit}) {
    _realm.write(() {
      if (email != null) canBo.email = email;
      if (soDienThoai != null) canBo.soDienThoai = soDienThoai;
      if (newUnit != null) canBo.unit = newUnit;
      // Ghi chú: Để cập nhật các object quan hệ (sucKhoe, hocVan), bạn cần
      // truyền vào đối tượng đã được Realm quản lý.
    });
  }

  // --- DELETE ---
  void deleteCanBoById(ObjectId id) {
    try {
      _realm.write(() {
        // 1. Truy vấn các đối tượng CanBoModel cần xóa bằng ID
        final resultsToDelete = _realm.query<CanBoModel>('id == \$0', [id]);

        // Nếu không tìm thấy, kết thúc
        if (resultsToDelete.isEmpty) {
          print('WARNING: Không tìm thấy Cán bộ ID: ${id.hexString} để xóa.');
          return;
        }

        // 2. Lặp qua các đối tượng (thường chỉ có 1 vì id là PrimaryKey)
        for (final canBo in resultsToDelete) {
          // BƯỚC A: XỬ LÝ QUAN HỆ MỘT-MỘT VÀ MỘT-NHIỀU (List)

          // Xử lý các quan hệ 1:1/1:N (List) để xóa đối tượng phụ thuộc
          // RealmList (List<...>) dùng deleteMany, Object (Model?) dùng delete

          // Quan hệ 1:1 (Có thể null)
          if (canBo.sucKhoe != null) _realm.delete(canBo.sucKhoe!);
          if (canBo.hocVan != null) _realm.delete(canBo.hocVan!);
          if (canBo.thoiQuen != null) _realm.delete(canBo.thoiQuen!);
          if (canBo.trangThaiGiaDinh != null)
            _realm.delete(canBo.trangThaiGiaDinh!);
          if (canBo.congViec != null) _realm.delete(canBo.congViec!);
          if (canBo.voChongConCai != null) _realm.delete(canBo.voChongConCai!);
          if (canBo.lichSuGiaDinhDacBiet != null)
            _realm.delete(canBo.lichSuGiaDinhDacBiet!);
          if (canBo.cccd != null) _realm.delete(canBo.cccd!);
          if (canBo.thongTinBoSung != null)
            _realm.delete(canBo.thongTinBoSung!);

          // Quan hệ 1:N (RealmList) - Sử dụng deleteMany
          if (canBo.diaChiList.isNotEmpty) _realm.deleteMany(canBo.diaChiList);
          if (canBo.hinhXam.isNotEmpty) _realm.deleteMany(canBo.hinhXam);
          if (canBo.mangXaHoi.isNotEmpty) _realm.deleteMany(canBo.mangXaHoi);
          if (canBo.thanhVienGiaDinh.isNotEmpty)
            _realm.deleteMany(canBo.thanhVienGiaDinh);
          if (canBo.viPhamPhapLuat.isNotEmpty)
            _realm.deleteMany(canBo.viPhamPhapLuat);
          if (canBo.diNuocNgoai.isNotEmpty)
            _realm.deleteMany(canBo.diNuocNgoai);

          // BƯỚC B: XÓA ĐỐI TƯỢNG CAN BO CHÍNH
          _realm.delete(canBo);
        }

        print(
            '✅ Xóa triệt để Cán bộ và tất cả ${resultsToDelete.length} quan hệ liên quan.');
      });
    } catch (e) {
      print('❌ Lỗi Realm khi xóa phân cấp Cán bộ: $e');
      // Thường lỗi xảy ra do đối tượng đã bị invalidated/closed
    }
  }

  RealmResults<CanBoModel> getCanBosByUnit(UnitModel unit) {
    // Tận dụng Backlink (canBoList) trong UnitModel để truy vấn
    return _realm.query<CanBoModel>('unit == \$0', [unit]);
  }

  // ✅ PHƯƠNG THỨC CẬP NHẬT CHUNG CHO TẤT CẢ FIELDS
  void updateCanBo({
    required CanBoModel canBo,
    String? hoTen,
    String? gioiTinh,
    DateTime? ngaySinh,
    String? soDienThoai,
    String? email,
    Iterable<int>? anhChanDung,
    UnitModel? unit,
    String? danToc,
    String? tonGiao,
    String? trinhDoVanHoa,
    bool? laDangVien,
    String? capUy,
    bool? laDoanVien,
    DateTime? ngayVaoDang,
    DateTime? ngayVaoDoan,
    String? capBac,
    String? chucVu,
    String? cnqs,
    DateTime? nhapngu,
    DateTime? xuatNgu,

    // Thêm tham số cho quan hệ 1:1
    // Lưu ý: Nếu tham số là null, Realm sẽ tự động gán null, nhưng nếu là đối tượng,
    // cần đảm bảo nó là đối tượng Realm đã được quản lý hoặc đối tượng mới.
    ThongTinSucKhoeModel? sucKhoe,
    List<DiaChiModel>? diaChiList,
    ThongTinHocVanModel? hocVan,
    ThongTinThoiQuenModel? thoiQuen,
    TrangThaiGiaDinhModel? trangThaiGiaDinh,
    List<ThongTinHinhXamModel>? hinhXam,
    List<MangXaHoiModel>? mangXaHoi,
    ThongTinCongViecModel? congViec,
    // Thêm tham số cho quan hệ 1:N (List)
    List<ThanhVienGiaDinhModel>? thanhVienGiaDinh,
    List<ViPhamPhapLuatModel>? viPhamPhapLuat,
    List<DiNuocNgoaiModel>? diNuocNgoai,
    VoChongConCaiModel? voChongConCai,
    LichSuGiaDinhDacBietModel? lichSuGiaDinhDacBiet,
    ThongTinCCCDModel? cccd,
    ThongTinBoSungModel? ttbs,
  }) {
    _realm.write(() {
      // Cập nhật trường cơ bản
      if (hoTen != null) canBo.hoTen = hoTen;
      if (gioiTinh != null) canBo.gioiTinh = gioiTinh;
      if (ngaySinh != null) canBo.ngaySinh = ngaySinh;
      if (soDienThoai != null) canBo.soDienThoai = soDienThoai;
      if (email != null) canBo.email = email;
      if (anhChanDung != null) {
        canBo.anhChanDung.clear();
        canBo.anhChanDung.addAll(anhChanDung);
      }
      if (unit != null) canBo.unit = unit;
      if (danToc != null) canBo.danToc = danToc;
      if (tonGiao != null) canBo.tonGiao = tonGiao;
      if (trinhDoVanHoa != null) canBo.trinhDoVanHoa = trinhDoVanHoa;
      if (laDangVien != null) canBo.laDangVien = laDangVien;
      if (capUy != null) canBo.capUy = capUy;
      if (laDoanVien != null) canBo.laDoanVien = laDoanVien;
      if (ngayVaoDang != null) canBo.ngayVaoDang = ngayVaoDang;
      if (ngayVaoDoan != null) canBo.ngayVaoDoan = ngayVaoDoan;
      if (capBac != null) canBo.capBac = capBac;
      if (chucVu != null) canBo.chucVu = chucVu;
      if (cnqs != null) canBo.cnqs = cnqs;
      if (nhapngu != null) canBo.nhapngu = nhapngu;
      if (xuatNgu != null) canBo.xuatNgu = xuatNgu;

      // Cập nhật quan hệ 1:1
      if (sucKhoe != null) canBo.sucKhoe = sucKhoe;
      if (diaChiList != null) {
        canBo.diaChiList.clear();
        canBo.diaChiList.addAll(diaChiList);
      }
      if (hocVan != null) canBo.hocVan = hocVan;
      if (thoiQuen != null) canBo.thoiQuen = thoiQuen;
      if (trangThaiGiaDinh != null) canBo.trangThaiGiaDinh = trangThaiGiaDinh;
      if (hinhXam != null) {
        canBo.hinhXam.clear();
        canBo.hinhXam.addAll(hinhXam);
      }
      if (mangXaHoi != null) {
        canBo.mangXaHoi.clear();
        canBo.mangXaHoi.addAll(mangXaHoi);
      }
      if (congViec != null) canBo.congViec = congViec;
      if (ngaySinh != null) canBo.ngaySinh = ngaySinh;
      if (soDienThoai != null) canBo.soDienThoai = soDienThoai;
      if (email != null) canBo.email = email;
      // Cập nhật quan hệ 1:N (List)
      if (thanhVienGiaDinh != null) {
        canBo.thanhVienGiaDinh.clear();
        canBo.thanhVienGiaDinh.addAll(thanhVienGiaDinh);
      }
      if (viPhamPhapLuat != null) {
        canBo.viPhamPhapLuat.clear();
        canBo.viPhamPhapLuat.addAll(viPhamPhapLuat);
      }
      if (diNuocNgoai != null) {
        canBo.diNuocNgoai.clear();
        canBo.diNuocNgoai.addAll(diNuocNgoai);
      }
      if (voChongConCai != null) {
        canBo.voChongConCai = voChongConCai;
      }
      if (lichSuGiaDinhDacBiet != null) {
        canBo.lichSuGiaDinhDacBiet = lichSuGiaDinhDacBiet;
      }
      if (ttbs != null) {
        canBo.thongTinBoSung = ttbs;
      }

      // Cập nhật quan hệ 1:N (List): Thao tác phải được thực hiện trên chính List của canBo
      //canBo.thanhVienGiaDinh.clear();
      //canBo.thanhVienGiaDinh.addAll(newMemberList);
    });
  }

  // ====================================================================
  // 1. HÀM CHUNG: LƯU MỘT ĐỐI TƯỢNG BẤT KỲ (Generic Save)
  // ====================================================================

  /// Lưu hoặc Cập nhật một đối tượng Realm bất kỳ (CanBo, DiaChi, HinhXam, v.v.).
  /// Sử dụng 'update: true' nếu đối tượng có @PrimaryKey.
  void save<T extends RealmObject>(T object) {
    if (_realm.isClosed) {
      throw RealmException('Realm đã đóng, không thể lưu dữ liệu.');
    }

    try {
      _realm.write(() {
        // Realm tự động cập nhật nếu đối tượng đã tồn tại (dựa trên @PrimaryKey)
        _realm.add(object, update: true);
        print('✅ Đã lưu/cập nhật đối tượng Realm: ${object.runtimeType}');
      });
    } catch (e) {
      print('❌ Lỗi khi lưu đối tượng ${object.runtimeType} vào Realm: $e');
      rethrow;
    }
  }

  // ====================================================================
  // 2. LƯU & CẬP NHẬT CÂY CANBO (Hàm phức tạp giữ nguyên)
  // ====================================================================

  /// Lưu hoặc Cập nhật một CanBoModel và các Models liên quan.
  void saveCanBoDetail(CanBoModel canBo) {
    if (_realm.isClosed) {
      throw RealmException('Realm đã đóng, không thể lưu dữ liệu.');
    }

    try {
      _realm.write(() {
        // Hàm này lưu toàn bộ cây Model (CanBo và 15 Models phụ)
        _realm.add(canBo, update: true);
        print(
            '✅ Đã lưu/cập nhật chiến sĩ chi tiết: ${canBo.hoTen} (${canBo.canBoCode})');
      });
    } catch (e) {
      print('❌ Lỗi khi lưu chiến sĩ chi tiết vào Realm: $e');
      rethrow;
    }
  }

  // ====================================================================
  // 3. TÌM KIẾM & ĐỌC (READ)
  // ====================================================================

  /// Tìm đối tượng theo ID (Dạng Generic)
  T? getById<T extends RealmObject>(ObjectId id) {
    return _realm.find<T>(id);
  }

  // ====================================================================
  // 4. XÓA (DELETE)
  // ====================================================================

  /// Xóa một đối tượng Realm bất kỳ.
  void delete<T extends RealmObject>(T object) {
    if (_realm.isClosed) return;

    try {
      _realm.write(() {
        _realm.delete(object);
        print('🗑️ Đã xóa đối tượng: ${object.runtimeType}');
      });
    } catch (e) {
      print('❌ Lỗi khi xóa đối tượng: $e');
    }
  }

  void updateThongTinBoSung(
    CanBoModel canBo, {
    required bool? phucVuLauDai,
    required String? moTaNguyenVongLauDai,
    required bool? coNguoiYeu,
    required Map<String, dynamic>? nguoiYeuData,
    required bool? thamGiaBangNhomToiPham,
    required bool? laQuanNhanTaoNguonDiaPhuong,
  }) {
    _realm.write(() {
      // 1. Khởi tạo/Lấy ThongTinBoSung hiện tại
      var thongTinBS =
          canBo.thongTinBoSung ?? _realm.add(ThongTinBoSungModel(ObjectId()));

      // 2. Cập nhật các trường
      thongTinBS.phucVuLauDai = phucVuLauDai;
      thongTinBS.moTaNguyenVongLauDai = moTaNguyenVongLauDai;
      thongTinBS.coNguoiYeu = coNguoiYeu;
      thongTinBS.thamGiaBangNhomToiPham = thamGiaBangNhomToiPham;
      thongTinBS.laQuanNhanTaoNguonDiaPhuong = laQuanNhanTaoNguonDiaPhuong;

      // 3. Xử lý thông tin người yêu
      if (coNguoiYeu == true && nguoiYeuData != null) {
        var nguoiYeu =
            thongTinBS.nguoiYeu ?? _realm.add(NguoiYeuModel(ObjectId()));
        nguoiYeu.hoTen = nguoiYeuData['hoTen'];
        nguoiYeu.ngaySinh = nguoiYeuData['ngaySinh'];
        nguoiYeu.soDienThoai = nguoiYeuData['soDienThoai'];
        thongTinBS.nguoiYeu = nguoiYeu;
      } else {
        thongTinBS.nguoiYeu = null; // Xóa thông tin người yêu nếu không có
      }

      // 4. Gán lại cho CanBo nếu ban đầu là null
      canBo.thongTinBoSung = thongTinBS;
    });
  }

  void deleteCanBosByIds(ids) {
    if (_realm.isClosed) return;

    try {
      for (var id in ids) {
        deleteCanBoById(ObjectId.fromHexString(id));
      }
    } catch (e) {
      print('❌ Lỗi khi xóa đối tượng: $e');
    }
  }
}
