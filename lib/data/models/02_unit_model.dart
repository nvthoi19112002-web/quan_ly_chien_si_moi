// lib/data/models/02_unit_model.dart

import 'package:realm/realm.dart';
import '01_can_bo_model.dart';

part '02_unit_model.realm.dart';

// Tên lớp private: _UnitModel
@RealmModel()
class $UnitModel {
  @PrimaryKey()
  late ObjectId id;

  late String tenDonVi;
  late String maDonVi;

  // QUAN HỆ ĐỆ QUY (Tham chiếu đến chính nó)
  // Phải dùng tên lớp private (_UnitModel) và là kiểu Optional (?)
  late $UnitModel? parentUnit;

  // Phải dùng tên lớp private (_UnitModel) và là kiểu Optional (?)
  late List<$UnitModel> childUnits;

  // QUAN HỆ MỘT-NHIỀU (List) - Tùy chọn (Nếu bạn muốn Unit biết danh sách chiến sĩ trực thuộc)
  // Phải dùng tên lớp công khai (CanBoModel)
  // Nếu bạn không cần quan hệ ngược này, bạn có thể xóa dòng dưới.
  //late List<CanBoModel> canBoList;
  late List<$CanBoModel> canBoList;
}

extension UnitModelPathExtension on UnitModel {
  /// Tính toán và trả về đường dẫn đầy đủ của đơn vị (ví dụ: "Đơn vị Gốc / Phòng Ban A / Tổ Nhóm X").
  String get fullPath {
    final List<String> pathSegments = [];
    UnitModel? current = this;

    // Lặp cho đến khi gặp đơn vị gốc (parentUnit == null)
    while (current != null) {
      pathSegments.add(current.tenDonVi);

      // Chuyển sang đơn vị cha
      current = current.parentUnit;
    }

    // Đảo ngược danh sách (để bắt đầu từ Root) và nối lại bằng dấu '/'
    return pathSegments.reversed.join(' / ');
  }

  // 🌟 (Tùy chọn) Getter để tính toán chiều sâu/level động 🌟
  int get depth {
    int count = 0;
    UnitModel? current = this;

    // Đếm số lần đi ngược lên cha
    while (current != null) {
      count++;
      current = current.parentUnit;
    }

    // Trả về level, level của Root là 1, con là 2, v.v.
    // Nếu bạn muốn level của Root là 0, dùng: return count - 1;
    return count;
  }
}
