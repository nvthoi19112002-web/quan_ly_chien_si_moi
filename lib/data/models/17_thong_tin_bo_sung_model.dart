// lib/models/thong_tin_bo_sung_model.dart

import 'package:realm/realm.dart';

part '17_thong_tin_bo_sung_model.realm.dart';

@RealmModel()
class $NguoiYeuModel {
  @PrimaryKey()
  late ObjectId id;

  late String? hoTen;
  late DateTime? ngaySinh;
  late String? soDienThoai;
}

@RealmModel()
class $ThongTinBoSungModel {
  @PrimaryKey()
  late ObjectId id;

  // 1. Tình nguyện phục vụ lâu dài
  late bool? phucVuLauDai;
  late String? moTaNguyenVongLauDai;

  // 2. Có người yêu chưa?
  late bool? coNguoiYeu;
  late $NguoiYeuModel? nguoiYeu; // Tham chiếu đến model người yêu

  // 3. Có tham gia băng nhóm tội phạm không?
  late bool? thamGiaBangNhomToiPham;

  // 4. Có phải là quân nhân tạo nguồn địa phương không?
  late bool? laQuanNhanTaoNguonDiaPhuong;
}

extension NguoiYeuModelExtension on NguoiYeuModel {
  NguoiYeuModel copyWith({
    String? hoTen,
    DateTime? ngaySinh,
    String? soDienThoai,
  }) {
    return NguoiYeuModel(
      // Luôn giữ lại id hiện tại
      id,
      hoTen: hoTen ?? this.hoTen,
      ngaySinh: ngaySinh ?? this.ngaySinh,
      soDienThoai: soDienThoai ?? this.soDienThoai,
    );
  }
}

extension ThongTinBoSungModelExtension on ThongTinBoSungModel {
  ThongTinBoSungModel copyWith({
    bool? phucVuLauDai,
    String? moTaNguyenVongLauDai,
    bool? coNguoiYeu,
    bool? thamGiaBangNhomToiPham,
    bool? laQuanNhanTaoNguonDiaPhuong,
    // Nếu tham số này được truyền vào (có thể là null), nó sẽ thay thế giá trị hiện tại.
    NguoiYeuModel? nguoiYeu,
  }) {
    return ThongTinBoSungModel(
      // Luôn giữ lại id hiện tại
      id,
      phucVuLauDai: phucVuLauDai ?? this.phucVuLauDai,
      moTaNguyenVongLauDai: moTaNguyenVongLauDai ?? this.moTaNguyenVongLauDai,
      coNguoiYeu: coNguoiYeu ?? this.coNguoiYeu,
      thamGiaBangNhomToiPham:
          thamGiaBangNhomToiPham ?? this.thamGiaBangNhomToiPham,
      laQuanNhanTaoNguonDiaPhuong:
          laQuanNhanTaoNguonDiaPhuong ?? this.laQuanNhanTaoNguonDiaPhuong,

      // Quan trọng: Sử dụng giá trị mới (nếu có) hoặc giá trị cũ
      nguoiYeu: nguoiYeu ?? this.nguoiYeu,
    );
  }
}
