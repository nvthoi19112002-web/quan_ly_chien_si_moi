import 'package:realm/realm.dart';

part '10_thong_tin_hinh_xam_model.realm.dart';

@RealmModel()
class $ThongTinHinhXamModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thông tin Hình xăm (Theo yêu cầu)
  late String noiDungXam; // content
  late String kichThuoc; // size
  late String viTri; // position
  late String yNghia; // meaning
  late String lyDoXam; // reason
}
