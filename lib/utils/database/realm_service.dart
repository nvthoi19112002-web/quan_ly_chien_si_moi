// lib/utils/database/realm_service.dart


import 'package:realm/realm.dart';

import '../../data/models/01_can_bo_model.dart';
import '../../data/models/02_unit_model.dart';
import '../../data/models/03_thong_tin_suc_khoe_model.dart';
import '../../data/models/04_thanh_vien_gia_dinh_model.dart';
import '../../data/models/05_vi_pham_phap_luat_model.dart';
import '../../data/models/06_dia_chi_model.dart';
import '../../data/models/07_thong_tin_hoc_van_model.dart';
import '../../data/models/08_thong_tin_thoi_quen_model.dart';
import '../../data/models/09_trang_thai_gia_dinh_model.dart';
import '../../data/models/10_thong_tin_hinh_xam_model.dart';
import '../../data/models/11_mang_xa_hoi_model.dart';
import '../../data/models/12_di_nuoc_ngoai_model.dart';
import '../../data/models/13_thong_tin_cong_viec_model.dart';
import '../../data/models/14_vo_chong_con_cai_model.dart';
import '../../data/models/15_lich_su_gia_dinh_dac_biet_model.dart';
import '../../data/models/16_thong_tin_cccd_model.dart';
import '../../data/models/17_thong_tin_bo_sung_model.dart';
// PHẢI CÓ TẤT CẢ CÁC IMPORTS CỦA FILE .realm.dart ĐÃ ĐƯỢC GENERATE

class RealmService {
  late Realm realm;

  static final RealmService instance = RealmService._internal();

  RealmService._internal() {
    RealmService();
  }

  RealmService() {
    // 1. Tăng Schema Version mỗi khi bạn thay đổi Model
    const int newSchemaVersion = 7; // Thay đổi từ 0 (hoặc phiên bản cũ) thành 1
    // 1. Khai báo Schema (Danh sách các Model công khai)
    final config = Configuration.local(
      [
        CanBoModel.schema,
        UnitModel.schema,
        ThongTinSucKhoeModel.schema,
        ThanhVienGiaDinhModel.schema,
        ViPhamPhapLuatModel.schema,
        DiaChiModel.schema,
        ThongTinHocVanModel.schema,
        ThongTinThoiQuenModel.schema,
        TrangThaiGiaDinhModel.schema,
        ThongTinHinhXamModel.schema,
        MangXaHoiModel.schema,
        DiNuocNgoaiModel.schema,
        ThongTinCongViecModel.schema,
        VoChongConCaiModel.schema,
        LichSuGiaDinhDacBietModel.schema,
        ThongTinCCCDModel.schema,
        ThongTinBoSungModel.schema,
        NguoiYeuModel.schema
      ],
      schemaVersion: newSchemaVersion,
      // ✅ THÊM CALLBACK ĐỂ XỬ LÝ MIGRATION
      migrationCallback: _migrationCallback,

      // ✅ (TÙY CHỌN, CHỈ DÙNG KHI TEST) Xóa DB nếu Migration lỗi
      // deleteRealmIfMigrationNeeded: true,
    );

    // 2. Khởi tạo Realm
    realm = Realm(config);

    // Tùy chọn: Thêm dữ liệu mẫu (ví dụ: một Unit gốc)
    _seedInitialData();
  }

  void _seedInitialData() {
    if (realm.all<UnitModel>().isEmpty) {
      realm.write(() {
        realm.add(UnitModel(ObjectId(), 'Bộ Chỉ Huy A', 'BCH01'));
      });
    }
  }

  void close() {
    realm.close();
  }

  void _migrationCallback(Migration migration, int oldSchemaVersion) {
    final newRealm = migration.newRealm;
    final oldRealm = migration.oldRealm;

    // Phiên bản di chuyển này giải quyết lỗi từ 0/1 lên 2
    if (oldSchemaVersion < 7) {
      // =================================================================
      // A. LỖI BẮT BUỘC: CanBoModel (M01)
      // =================================================================
      final allCanBo = newRealm.all<CanBoModel>();
      for (final newObject in allCanBo) {
        final oldObject = oldRealm.find('CanBoModel', newObject.id);

        if (oldObject != null) {
          // 1. XỬ LÝ: diaChiThuongTru (Xóa) -> diaChiList (Thêm)
          final oldDiaChiThuongTru = oldObject.dynamic as RealmObject?;
          if (oldDiaChiThuongTru != null) {
            // Lấy dữ liệu từ đối tượng địa chỉ cũ
            final oldLoaiDiaChi =
                oldDiaChiThuongTru.dynamic.get<String>('loaiDiaChi') as String?;
            final oldXaCode =
                oldDiaChiThuongTru.dynamic.get<String>('xaCode') as String?;
            final oldXa =
                oldDiaChiThuongTru.dynamic.get<String>('xaName') as String?;
            final oldTinhCode =
                oldDiaChiThuongTru.dynamic.get<String>('tinhCode') as String?;
            final oldTinh =
                oldDiaChiThuongTru.dynamic.get<String>('tinhName') as String?;
            final oldThon =
                oldDiaChiThuongTru.dynamic.get<String>('thon') as String?;

            final newDiaChiModel = DiaChiModel(ObjectId(),
                loaiDiaChi: oldLoaiDiaChi ?? 'Thường trú',
                tinhCode: oldTinhCode ?? '',
                tinhName: oldTinh ?? '',
                xaCode: oldXaCode ?? '',
                xaName: oldXa ?? '',
                thon: oldThon ?? '');
            newObject.diaChiList.add(newDiaChiModel);
          }

          // 2. XỬ LÝ: hinhXam (1:1) -> hinhXamList (1:N)
          final oldHinhXam =
              oldObject.dynamic.get('hinhXam') as ThongTinHinhXamModel?;
          if (oldHinhXam != null) {
            newObject.hinhXam.add(oldHinhXam);
          }

          // 3. XỬ LÝ: mangXaHoi (1:1) -> mangXaHoiList (1:N)
          final oldMangXaHoi =
              oldObject.dynamic.get('mangXaHoi') as MangXaHoiModel?;
          if (oldMangXaHoi != null) {
            newObject.mangXaHoi.add(oldMangXaHoi);
          }

          // =================================================================
          // 2. Xử lý chuyển đổi LỊCH SỬ GIA ĐÌNH ĐẶC BIỆT (lichSuGiaDinhDacBiet): 1:N -> 1:1
          // =================================================================
          var oldLichSuList = oldObject.dynamic.get('lichSuGiaDinhDacBiet')
              as LichSuGiaDinhDacBietModel?;

          if (oldLichSuList != null) {
            // QUY TẮC: Giữ lại phần tử ĐẦU TIÊN
            final firstLichSu = oldLichSuList;

            // Gán phần tử đầu tiên vào thuộc tính 'lichSuGiaDinhDacBiet' mới (kiểu 1:1)
            oldObject.dynamic.set('lichSuGiaDinhDacBiet', firstLichSu);
          } else {
            oldObject.dynamic.set('lichSuGiaDinhDacBiet', null);
          }

          final oldVoChongConCaiList = oldObject.dynamic.get('voChongConCai')
              as List<VoChongConCaiModel>?;

          if (oldVoChongConCaiList != null && oldVoChongConCaiList.isNotEmpty) {
            // QUY TẮC: Giữ lại phần tử ĐẦU TIÊN
            final firstVoChongConCai = oldVoChongConCaiList.first;

            // Gán phần tử đầu tiên vào thuộc tính 'voChongConCai' mới (kiểu 1:1)
            oldObject.dynamic.set('voChongConCai', firstVoChongConCai);
          } else {
            // Nếu List cũ rỗng, gán null cho thuộc tính 1:1 mới
            oldObject.dynamic.set('voChongConCai', null);
          }
        }
      }

      // =================================================================
      // B. LỖI BẮT BUỘC: DiaChiModel (M06)
      // =================================================================
    }
  }
}
