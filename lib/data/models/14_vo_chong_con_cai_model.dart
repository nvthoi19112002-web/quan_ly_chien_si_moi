import 'package:realm/realm.dart';

part '14_vo_chong_con_cai_model.realm.dart';

@RealmModel()
class $VoChongConCaiModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Vợ/Chồng/Con cái (Theo yêu cầu)
  late bool daKetHon; // is_married
  late bool daDangKyKetHon; // is_marriage_registered

  late bool coCon; // has_children
  late String? lyDoCoCon; // children_reason (Lý do có con, nếu cần giải thích)
  late bool daDangKyKhaiSinh; // is_birth_registered

  // Thông tin về Vợ/Chồng
  late String? tenVoChong; // spouse_name
  late String? diaChiVoChong; // spouse_address
  late String? ngheNghiepVoChong; // spouse_occupation
  late String? sdtVoChong; // spouse_phone
}
