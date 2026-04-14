import 'package:realm/realm.dart';

part '06_dia_chi_model.realm.dart';

@RealmModel()
class $DiaChiModel {
  @PrimaryKey()
  late ObjectId id;

  // 1. Loại Địa chỉ
  late String? loaiDiaChi; // Ví dụ: 'QueQuan', 'ChoOHienNay'

  // 2. Cấp Tỉnh/Thành phố (Cấp 1)
  late String? tinhCode; // Mã code của Tỉnh/Thành phố (VD: '01', '79')
  late String? tinhName; // Tên Tỉnh/Thành phố (VD: 'Thành phố Hà Nội')

  // 3. Cấp Xã/Phường/Thị trấn (Cấp 2)
  // Đây là cấp chi tiết nhất trong dữ liệu hành chính sau sáp nhập
  late String? xaCode; // Mã code của Xã/Phường (VD: '00004', '00025')
  late String? xaName; // Tên Xã/Phường (VD: 'Phường Ba Đình')

  late String? thon; // Tên Thôn/Ấp/Tổ dân phố (VD: 'Tổ dân phố số 1')
}
