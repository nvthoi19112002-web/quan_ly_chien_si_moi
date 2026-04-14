import 'package:realm/realm.dart';

part '09_trang_thai_gia_dinh_model.realm.dart';

@RealmModel()
class $TrangThaiGiaDinhModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Trạng thái Gia đình (Theo yêu cầu)
  late String hoanCanhGiaDinh; // family_circumstance (Enum: Hoàn cảnh gia đình)
  late String?
  moTaKhoKhan; // circumstance_description (Mô tả chi tiết khó khăn)
  late double?
  thuNhapGiaDinh; // family_income (Thu nhập gia đình hàng tháng/năm)
  late String? lyDoKhoKhan; // hardship_reason (Lý do khó khăn, nếu có)

  late String songVoiAi; // living_with (Ví dụ: Cha mẹ, Vợ/chồng, Một mình)

  // Các trường liên quan đến tình trạng hôn nhân/con cái
  late bool
  laConNgoaiThu; // is_out_of_wedlock (Con ngoài giá thú - Sinh ra trước hôn nhân)
  late bool
  boMeDangKyKetHon; // is_parents_married (Cha mẹ có đăng ký kết hôn không)
  late bool
  laConNgoaiHon; // is_illegitimate_child (Con ngoại hôn - Sinh ra khi bố/mẹ đã có vợ/chồng khác)

  late bool boMeLyHon; // is_divorced
  late String? lyDoLyHon; // divorce_reason

  late int laConThuMay; // child_order (Vị trí con thứ mấy trong gia đình)
}
