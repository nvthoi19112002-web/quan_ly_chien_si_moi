// lib/features/unit_management/application/unit_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';
import '../../../core/di/injection_container.dart';
import '../../../data/models/02_unit_model.dart';
import '../../../data/repositories/unit_repository.dart';
import 'unit_notifier.dart';

// ✅ PROVIDER CUNG CẤP DANH SÁCH UNITS (Dùng cho UI Cây chính, chỉ load Root Units)
final unitNotifierProvider =
    StateNotifierProvider<UnitNotifier, RealmResults<UnitModel>?>(
  (ref) {
    // Lấy UnitRepository từ GetIt (hệ thống DI)
    final repository = locator<UnitRepository>();
    return UnitNotifier(repository);
  },
);

// ✅ PROVIDER CUNG CẤP REPOSITORY TRỰC TIẾP (Hữu ích cho các màn hình không cần StateNotifier)
final unitRepositoryProvider = Provider<UnitRepository>(
  (ref) => locator<UnitRepository>(),
);

// 🌟 PROVIDER CUNG CẤP TẤT CẢ UNITS (Dùng cho Dropdown Đơn vị Cha) 🌟
final allUnitsProvider = StreamProvider.autoDispose<List<UnitModel>>((ref) {
  // Lấy UnitRepository từ GetIt
  final repository = ref.watch(unitRepositoryProvider);

  // 🌟 GỌI getAllUnits() TỪ REPOSITORY 🌟
  final allUnitsResults = repository.getAllUnits();

  // Chuyển đổi RealmResults.changes (Live Collection) thành Stream<List<UnitModel>>
  // Điều này đảm bảo khi bất kỳ đơn vị nào được thêm/sửa/xóa, Stream sẽ tự động cập nhật
  return allUnitsResults.changes.map((event) => event.results.toList());
});
