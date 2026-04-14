import 'package:realm/realm.dart';

part '03_thong_tin_suc_khoe_model.realm.dart';

@RealmModel()
class $ThongTinSucKhoeModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thông Tin Sức Khỏe (Theo yêu cầu)
  late int loaiSucKhoe; // health_category (1, 2, 3)
  late double chieuCao; // height
  late double canNang; // weight
  late String benhDangMac; // current_diseases
}
