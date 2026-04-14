import 'package:realm/realm.dart';

part '11_mang_xa_hoi_model.realm.dart';

@RealmModel()
class $MangXaHoiModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Mạng xã hội (Theo yêu cầu)
  late String nenTang; // platform (Ví dụ: Facebook, Zalo, TikTok)
  late String taiKhoan; // account_name (Tên tài khoản hoặc ID)
  late String? ghiChu; // note (Ghi chú thêm, có thể null)
}
