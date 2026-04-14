import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';
import '../../../data/models/02_unit_model.dart';
import '../core/accessors/unit_accessor.dart';
import '../features/unit_management/application/unit_providers.dart'; // Giả định nơi định nghĩa unitNotifierProvider

// StateNotifier quản lý UnitModel? hiện tại
class CurrentUnitNotifier extends StateNotifier<UnitModel?> {
  final Ref ref;

  // Nhận Ref trong constructor để truy cập các Providers khác
  CurrentUnitNotifier(this.ref) : super(null);

  // ⭐️ HÀM TRUY VẤN VÀ THIẾT LẬP UNIT ⭐️
  // Hàm này sẽ tìm kiếm UnitModel từ Realm và thiết lập trạng thái
  void loadUnitById(ObjectId unitId) {
    // 1. Truy cập UnitNotifier gốc để tìm kiếm (đây là nơi logic tìm kiếm Realm diễn ra)
    // Giả định UnitNotifier có hàm findUnitById(ObjectId)
    final unitNotifier = ref.read(unitNotifierProvider.notifier);

    // 2. Tìm kiếm UnitModel đã được quản lý (Managed Object)
    final UnitModel? unit = unitNotifier.findUnitById(unitId);
    UnitAccessor.registerUnit(unit);

    // 3. Thiết lập trạng thái mới
    if (unit != null) {
      state = unit;
      print('Unit hiện tại đã được thiết lập: ${unit.tenDonVi}');
    } else {
      state = null;
      print('Không tìm thấy Unit với ID: ${unitId.hexString}');
    }
  }

  // HÀM XÓA TRẠNG THÁI (Khi thoát trang)
  void clearUnit() {
    state = null;
    print('Unit hiện tại đã được xóa.');
  }
}
