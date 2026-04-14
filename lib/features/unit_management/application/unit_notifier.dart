// lib/features/unit_management/application/unit_notifier.dart

import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';

import '../../../data/models/02_unit_model.dart';
import '../../../data/repositories/unit_repository.dart';

// 1. Lớp Notifier
class UnitNotifier extends StateNotifier<RealmResults<UnitModel>?> {
  final UnitRepository _repository;

  UnitNotifier(this._repository) : super(null) {
    loadRootUnits();
  }

  // Tải Unit từ Repository (RealmResults là live collection)
  void loadRootUnits() {
    try {
      state = _repository.getRootUnits();
    } catch (e) {
      print('Error loading root units: $e');
      state = null;
    }
  }

  // Tải Unit từ Repository (RealmResults là live collection)
  void loadAllUnits() {
    try {
      state = _repository.getAllUnits();
    } catch (e) {
      print('Error loading root units: $e');
      state = null;
    }
  }

  // 2. HÀM THÊM MỚI (Hỗ trợ Đơn vị Cha)
  void addUnit(String tenDonVi, String maDonVi,
      UnitModel? parentUnit // 🌟 Thêm tham số parentUnit 🌟
      ) {
    // Sẽ gọi hàm trong repository để xử lý logic tính toán level
    _repository.createUnit(tenDonVi, maDonVi, parentUnitId: parentUnit?.id);
    // Không cần gọi loadUnits() vì RealmResults là live collection,
    // nhưng có thể cần nếu logic createUnit thay đổi kết quả getRootUnits
    loadRootUnits();
  }

  // 3. HÀM CẬP NHẬT ĐƠN VỊ (MỚI)
  void updateUnit(
    UnitModel unitToUpdate,
    String newName,
    String newCode,
    UnitModel? newParentUnit, // 🌟 Thêm tham số parentUnit mới 🌟
  ) {
    _repository.updateUnit(
      unitToUpdate,
      newName,
      newCode,
      newParentUnit,
    );
    // Tương tự, không cần gọi loadUnits() nếu unitToUpdate vẫn là Root Unit
    // hoặc logic updateUnit trong repository tự xử lý cập nhật Level/Tree.
    // Nếu đơn vị chuyển từ con thành gốc, loadUnits() sẽ cập nhật state.
    loadRootUnits();
  }

  // 4. HÀM XÓA ĐƠN VỊ (Giữ nguyên)
  void deleteUnit(UnitModel unit) {
    _repository.deleteUnit(unit);
    loadRootUnits();
  }

  // 5. HÀM TÌM KIẾM THEO ID (Giữ nguyên)
  UnitModel? findUnitById(ObjectId unitId) {
    return _repository.getUnitById(unitId);
  }

  List<UnitModel> getAllUnits() {
    return _repository.getAllUnits().toList();
  }
}
