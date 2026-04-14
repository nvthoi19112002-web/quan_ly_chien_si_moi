// lib/core/di/injection_container.dart

// Giả định bạn đang sử dụng GetIt (hoặc thư viện tương tự)
import 'package:get_it/get_it.dart';

import '../../data/repositories/can_bo_repository.dart';
import '../../data/repositories/unit_repository.dart';
import '../../utils/database/realm_service.dart';

final locator = GetIt.instance; // Instance toàn cục (hoặc tên khác)

void setupLocator() {
  // ==================== SERVICES ====================

  // Đăng ký RealmService như một Singleton.
  // Chỉ cần một instance duy nhất quản lý kết nối DB.
  locator.registerLazySingleton<RealmService>(
    () => RealmService(),
  );

  // ==================== REPOSITORIES ====================

  // Đăng ký UnitRepository
  // Nó phụ thuộc vào RealmService (lấy qua locator())
  locator.registerLazySingleton<UnitRepository>(
    () => UnitRepository(locator<RealmService>()),
  );

  // Đăng ký CanBoRepository
  // Nó cũng phụ thuộc vào RealmService
  locator.registerLazySingleton<CanBoRepository>(
    () => CanBoRepository(locator<RealmService>()),
  );

  // --- Tiếp theo: Đăng ký Providers/Notifiers (State Management) ---
  // ...
}
