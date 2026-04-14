import 'package:realm/realm.dart';

part '15_lich_su_gia_dinh_dac_biet_model.realm.dart';

@RealmModel()
class $LichSuGiaDinhDacBietModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Lịch sử Gia đình Đặc biệt (Theo yêu cầu)

  // Thông tin về chính sách xã hội
  late bool conNguyQuan; // is_nguy_quan
  late String? moTaNguyQuan; // nguy_quan_desc

  late bool conThuongBenhBinh; // is_war_invalid
  late String? moTaThuongBenhBinh; // war_invalid_desc

  late bool conLietSi; // is_martyr_child
  late String? moTaLietSi; // martyr_child_desc

  late bool chauMeVNAH; // is_hero_grandchild
  late String? moTaMeVNAH; // hero_grandchild_desc (Cháu Mẹ Việt Nam Anh Hùng)

  // Thông tin về nguồn gốc/quan hệ công tác
  late bool conCanBoDangVien; // is_party_cadre_child
  late String?
      thongTinCanBo; // cadre_info (Họ tên, Quan hệ của chiến sĩ/đảng viên đó)

  late bool nguoiThanQuanDoi; // is_military_relative
  late String?
      moTaNguoiThanQuanDoi; // military_relative_desc (Mô tả người thân trong quân đội/công an)

  // Thông tin về bệnh tật
  late String?
      benhDiTruyenGiaDinh; // family_illness_desc (Mô tả bệnh di truyền trong gia đình)
  late String?
      benhNguoiThanDangMac; // relative_illness_desc (Mô tả bệnh người thân đang mắc)
  late String?
      thoiGianBenhNguoiThan; // relative_illness_time (Thời gian phát hiện/mắc bệnh)
}
