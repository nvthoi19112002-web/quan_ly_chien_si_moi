import 'package:realm/realm.dart';

part '08_thong_tin_thoi_quen_model.realm.dart';

@RealmModel()
class $ThongTinThoiQuenModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thông tin Thói quen (Theo yêu cầu)
  late bool nghienRuou; // is_alcohol_addict
  late String? moTaRuou; // alcohol_level (Mô tả mức độ rượu bia)

  late bool nghienThuoc; // is_smoke_addict
  late String? moTaThuoc; // smoke_level (Mô tả mức độ thuốc lá)

  late bool nghienGame; // is_game_addict
  late String? moTaGame; // game_level (Mô tả mức độ game)

  late bool coNhuomToc; // is_dyed_hair
  late String?
  moTaNhuomToc; // dyed_hair_description (Mô tả màu, thời gian nhuộm)

  late bool coNoNan; // has_debt
  late String? moTaNoNan; // debt_description (Mô tả chi tiết khoản nợ, nếu có)
}
