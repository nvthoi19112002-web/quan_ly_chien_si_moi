import '../../data/models/02_unit_model.dart';

class UnitAccessor {
  static UnitModel? _currentUnit;

  static UnitModel? get currentUnit => _currentUnit;

  // ⭐️ HÀM ĐĂNG KÝ (REGISTER) GIÁ TRỊ ⭐️
  static void registerUnit(UnitModel? unit) {
    _currentUnit = unit;
    print('UnitAccessor: Đã cập nhật Unit tĩnh thành: ${unit?.tenDonVi}');
  }
}
