import 'package:realm/realm.dart';

// Import 14 Models liên quan (đã được đánh STT)
import '02_unit_model.dart';
import '03_thong_tin_suc_khoe_model.dart';
import '04_thanh_vien_gia_dinh_model.dart';
import '05_vi_pham_phap_luat_model.dart';
import '06_dia_chi_model.dart';
import '07_thong_tin_hoc_van_model.dart';
import '08_thong_tin_thoi_quen_model.dart';
import '09_trang_thai_gia_dinh_model.dart';
import '10_thong_tin_hinh_xam_model.dart';
import '11_mang_xa_hoi_model.dart';
import '12_di_nuoc_ngoai_model.dart';
import '13_thong_tin_cong_viec_model.dart';
import '14_vo_chong_con_cai_model.dart';
import '15_lich_su_gia_dinh_dac_biet_model.dart';
import '16_thong_tin_cccd_model.dart';
import '17_thong_tin_bo_sung_model.dart';

part '01_can_bo_model.realm.dart';

@RealmModel()
class $CanBoModel {
  @PrimaryKey()
  late ObjectId id;

  // Khóa Nhất Quán (Dùng để đồng bộ và liên kết)
  @Indexed()
  late String canBoCode;

  late String hoTen;
  late String gioiTinh;
  late DateTime ngaySinh;
  late String soDienThoai;
  late String email;

  @MapTo('anhChanDung')
  late List<int> anhChanDung;

// Thông tin cá nhân bổ sung
  late String? danToc;
  late String? tonGiao;
  late String? trinhDoVanHoa; // Thêm Trình độ Văn hóa

  // Thông tin Chính trị
  late bool? laDangVien;
  late DateTime? ngayVaoDang;
  late String? capUy; // Cấp ủy (Ví dụ: Chi ủy, Đảng ủy cơ sở)
  late bool? laDoanVien; // Thêm Đoàn viên
  late DateTime? ngayVaoDoan; // Thêm Ngày vào Đoàn

  // Thông tin Quân sự/Công an
  late String? capBac; // Cấp bậc (Ví dụ: Đại úy, Thượng úy)
  late String? chucVu; // Chức vụ (Ví dụ: Trưởng phòng, Phó đội)
  late String? cnqs; // Chuyên nghiệp Quân sự/Công an
  late DateTime? nhapngu;
  late DateTime? xuatNgu;

  // ===============================================
  // QUAN HỆ 1:1/N:1 (Mỗi chiến sĩ thuộc 1 đơn vị, có 1 thông tin sức khỏe...)
  // ===============================================
  late $UnitModel? unit; // Mỗi chiến sĩ thuộc 1 đơn vị

  // Quan hệ 1:1: Thông tin sức khỏe
  late $ThongTinSucKhoeModel? sucKhoe;

  // Quan hệ 1:1: Địa chỉ thường trú
  late List<$DiaChiModel> diaChiList;

  // Quan hệ 1:1: Thông tin học vấn
  late $ThongTinHocVanModel? hocVan;

  // Quan hệ 1:1: Thông tin thói quen
  late $ThongTinThoiQuenModel? thoiQuen;

  // Quan hệ 1:1: Trạng thái gia đình
  late $TrangThaiGiaDinhModel? trangThaiGiaDinh;

  // Quan hệ 1:1: Thông tin hình xăm
  late List<$ThongTinHinhXamModel> hinhXam;

  // Quan hệ 1:1: Mạng xã hội
  late List<$MangXaHoiModel> mangXaHoi;

  // Quan hệ 1:1: Thông tin công việc
  late $ThongTinCongViecModel? congViec;

  // ===============================================
  // QUAN HỆ 1:N (List/Set) (Mỗi chiến sĩ có nhiều thành viên, nhiều lần vi phạm...)
  // ===============================================

  // Quan hệ 1:N: Danh sách các thành viên gia đình khác (cha, mẹ, anh, chị, em)
  late List<$ThanhVienGiaDinhModel> thanhVienGiaDinh;

  // Quan hệ 1:N: Lịch sử vi phạm pháp luật
  late List<$ViPhamPhapLuatModel> viPhamPhapLuat;

  // Quan hệ 1:N: Lịch sử đi nước ngoài
  late List<$DiNuocNgoaiModel> diNuocNgoai;

  // Quan hệ 1:N: Thông tin vợ/chồng và con cái
  late $VoChongConCaiModel? voChongConCai;

  // Quan hệ 1:N: Lịch sử gia đình đặc biệt
  late $LichSuGiaDinhDacBietModel? lichSuGiaDinhDacBiet;
  late $ThongTinCCCDModel? cccd;
  late $ThongTinBoSungModel? thongTinBoSung;
}

// THÊM EXTENSION NÀY VÀO CUỐI FILE CỦA BẠN
extension CanBoModelEJson on CanBoModel {
  // Tạo hàm public static để gọi phương thức chuyển đổi được sinh ra
  static CanBoModel fromEJsonPublic(Map<String, dynamic> eJson) {
    // Gọi phương thức private được sinh ra.
    // Chúng ta phải gọi nó thông qua tên lớp được sinh ra (CanBoModel)
    // vì nó là một phương thức static được định nghĩa trong file .realm.dart.

    // Lưu ý: Cú pháp gọi này thường hoạt động, nếu không,
    // bạn có thể phải dùng tên class được sinh ra nếu Realm không cho phép gọi trực tiếp qua class public.
    return CanBoModel._fromEJson(eJson);
  }
}
