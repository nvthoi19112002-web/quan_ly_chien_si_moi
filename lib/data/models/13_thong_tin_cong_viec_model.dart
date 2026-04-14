import 'package:realm/realm.dart';

part '13_thong_tin_cong_viec_model.realm.dart';

@RealmModel()
class $ThongTinCongViecModel {
  @PrimaryKey()
  late ObjectId id;

  // Lược đồ của Model Thông tin Công việc (Theo yêu cầu)
  late String congViec; // job_category (Enum: Loại công việc/nghề nghiệp)
  late bool lamAnXa; // is_working_away (Có làm ăn xa khỏi nơi cư trú không)
  late double thuNhap; // income (Thu nhập bình quân)
  late String?
  nangKhieu; // talent (Năng khiếu, ví dụ: Ca hát, Thể thao, Vi tính)
  late String? moTaNangKhieu; // talent_description (Mô tả chi tiết năng khiếu)
}
