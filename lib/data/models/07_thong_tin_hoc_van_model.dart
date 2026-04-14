import 'package:realm/realm.dart';

part '07_thong_tin_hoc_van_model.realm.dart';

@RealmModel()
class $ThongTinHocVanModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thông tin Học vấn (Theo yêu cầu)
  late String? tenTruong; // school_name
  late String? chuyenNganh; // major
  late bool coBaoLuu; // is_reserved (Có bảo lưu hay không)
  late String? thoiGianBaoLuu; // reserve_time (Thời gian bảo lưu, nếu có)
}
