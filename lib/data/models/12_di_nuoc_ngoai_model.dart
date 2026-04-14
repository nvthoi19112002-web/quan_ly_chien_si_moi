import 'package:realm/realm.dart';

part '12_di_nuoc_ngoai_model.realm.dart';

@RealmModel()
class $DiNuocNgoaiModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Đi nước ngoài (Theo yêu cầu)
  late String
      hoTen; // full_name (Tên người đi, có thể là chiến sĩ hoặc người thân)
  late String
      quanHe; // relationship (Quan hệ với chiến sĩ: Bản thân, Vợ/chồng, Con...)
  late String dienDi; // travel_type (Ví dụ: Du lịch, Công tác, Học tập)
  late String quocGia; // country
  late String
      thoiGianDi; // travel_period (Khoảng thời gian đi, ví dụ: "2024-05-01 đến 2024-05-15")
  late String? ghiChu; // note
}
