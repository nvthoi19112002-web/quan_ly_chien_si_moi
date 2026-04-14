// lib/features/general/application/unit_providers.dart

// 1. Repository/Service (Giả định)
// final unitRepositoryProvider = Provider((ref) => UnitRepository());

// 2. Family Provider để lấy UnitModel dựa trên ObjectId
// Provider này sẽ tìm UnitModel được quản lý từ Realm bằng ID
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../data/models/02_unit_model.dart';
import '../../../utils/current_unit_state.dart';

final currentUnitProvider =
    StateNotifierProvider<CurrentUnitNotifier, UnitModel?>((ref) {
  // Trả về Notifier, truyền ref vào để nó có thể tự xử lý logic truy vấn
  return CurrentUnitNotifier(ref);
});

// Lưu ý: unitNotifier.findUnitById(unitId) cần trả về UnitModel?
