// lib/data/repositories/unit_repository.dart

import 'package:realm/realm.dart';

import '../../utils/database/realm_service.dart';
import '../models/01_can_bo_model.dart';
import '../models/02_unit_model.dart';

class UnitRepository {
  final RealmService _realmService;

  UnitRepository(this._realmService);

  Realm get _realm => _realmService.realm; // Tiện ích truy cập nhanh

  // --- CREATE ---
  void createUnit(String tenDonVi, String maDonVi,
      {UnitModel? parent, ObjectId? parentUnitId}) {
    _realm.write(() {
      UnitModel? parentUnit;
      if (parentUnitId != null) {
        // Sử dụng Realm's find<T>(id) để tìm đối tượng cha
        parentUnit = _realm.find<UnitModel>(parentUnitId);
      }
      final newUnit = _realm.add(UnitModel(
        ObjectId(),
        tenDonVi,
        maDonVi,
        parentUnit: parentUnit,
      ));

      if (parentUnit != null) {
        parentUnit.childUnits.add(newUnit);
      }
    });
  }

  // --- READ ---
  RealmResults<UnitModel> getAllUnits() {
    // 1. Lấy tất cả các đối tượng (all<UnitModel> đã trả về RealmResults)
    return _realm.all<UnitModel>();
  }

  // ✅ PHƯƠNG THỨC MỚI: Chỉ lấy các Unit Gốc (Root Units)
  RealmResults<UnitModel> getRootUnits() {
    // Truy vấn: Chỉ lấy những Unit có parentUnit == null, và sắp xếp
    return _realm.query<UnitModel>('parentUnit == null SORT(tenDonVi ASC)');
  }

  // Lấy Unit theo ID
  UnitModel? getUnitById(ObjectId id) {
    return _realm.find<UnitModel>(id);
  }

// --- HÀM CẬP NHẬT CHÍNH ---
  void updateUnit(
    UnitModel unitToUpdate,
    String newName,
    String newCode,
    UnitModel? newParentUnit,
  ) {
    if (newName.isEmpty || newCode.isEmpty) {
      // Có thể thêm logic ném ngoại lệ hoặc ghi log ở đây
      return;
    }

    // 2. Thực hiện cập nhật trong giao dịch ghi của Realm
    _realm.write(() {
      // 2a. Cập nhật các trường cơ bản
      unitToUpdate.tenDonVi = newName;
      unitToUpdate.maDonVi = newCode;

      // 2b. Cập nhật liên kết Đơn vị Cha
      unitToUpdate.parentUnit = newParentUnit;
    });
  }

  // --- DELETE ---
  void deleteUnit(UnitModel unit) {
    _realm.write(() {
      // Bắt đầu quá trình xóa đệ quy
      _recursiveDelete(unit);
    });
  }

  void _recursiveDelete(UnitModel unit) {
    // Lấy danh sách con (cần tạo bản sao vì RealmResults sẽ bị thay đổi khi xóa)
    final List<UnitModel> children = unit.childUnits.toList();

    // 1. Xóa tất cả các đơn vị con (ĐỆ QUY)
    for (final child in children) {
      _recursiveDelete(child);
    }

    final canBoList = _realm.query<CanBoModel>('unit == \$0', [unit]).toList();
    _realm.deleteMany(canBoList);

    // 3. Xóa đơn vị hiện tại
    try {
      if (unit.isManaged && unit.isValid) {
        _realm.delete(unit);
        print('Đã xóa đơn vị');
      }
    } catch (e) {
      // Xử lý trường hợp đối tượng không còn hợp lệ (unmanaged/deleted)
      print('Lỗi khi xóa đơn vị: $e');
    }
  }
}
