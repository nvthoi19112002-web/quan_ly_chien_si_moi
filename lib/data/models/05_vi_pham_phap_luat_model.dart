import 'package:realm/realm.dart';

part '05_vi_pham_phap_luat_model.realm.dart';

@RealmModel()
class $ViPhamPhapLuatModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Vi phạm Pháp luật (Theo yêu cầu)
  late String tenNguoiViPham; // violator_name
  late String quanHe; // relationship
  late String
  thoiGianViPham; // violation_time (Sẽ lưu dưới dạng String, ví dụ: '2025-01-15')
  late String noiDungViPham; // content
  late String
  hinhThucXuLy; // penalty_type (Enum: Phạt tiền, Tù, Án treo, Cưa xử lý)
  late String mucDoXuLy; // level
  late String loaiViPham; // violation_type (Enum: Hành chính, TNGT, Hình sự)
  late String lyDoViPham; // reason
  late String hauQua; // consequence
  late String ghiChuThem; // note
}
