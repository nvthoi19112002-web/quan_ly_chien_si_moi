import 'package:realm/realm.dart';

part '04_thanh_vien_gia_dinh_model.realm.dart';

@RealmModel()
class $ThanhVienGiaDinhModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thành viên Gia đình (Theo yêu cầu)
  late String hoTen; // full_name
  late String quanHe; // relationship (Enum - Sẽ lưu dưới dạng String)

  // Sử dụng String và thêm dấu '?' cho các trường có thể null
  late String? ngaySinh; // dob
  late String? ngheNghiep; // occupation
  late bool daMat; // is_deceased
  late String? thoiGianMat; // date_of_death
  late String? soDienThoai; // phone
}
