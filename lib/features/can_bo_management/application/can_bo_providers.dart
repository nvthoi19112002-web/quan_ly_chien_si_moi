// lib/features/can_bo_management/application/can_bo_providers.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:realm/realm.dart';
import '../../../core/di/injection_container.dart';
import '../../../data/models/01_can_bo_model.dart';
import '../../../data/repositories/can_bo_repository.dart';
import 'can_bo_detail_form_notifier.dart';
import 'can_bo_notifier.dart';

// ✅ PROVIDER CUNG CẤP REPOSITORY TRỰC TIẾP
final canBoRepositoryProvider = Provider<CanBoRepository>(
  (ref) => locator<CanBoRepository>(),
);

// ✅ PROVIDER CUNG CẤP DANH SÁCH chiến sĩ (StateNotifier)
final canBoNotifierProvider =
    StateNotifierProvider<CanBoNotifier, RealmResults<CanBoModel>?>(
  (ref) {
    // Lấy CanBoRepository từ GetIt (hệ thống DI)
    final repository = locator<CanBoRepository>();
    return CanBoNotifier(repository);
  },
);
// =========================================================================
// PROVIDER CHÍNH: Cung cấp CanBoNotifier
// =========================================================================
final canBoDetailFormNotifierProvider =
    ChangeNotifierProvider<CanBoDetailFormNotifier>(
  (ref) => CanBoDetailFormNotifier(),
);

final isSavingProvider = StateProvider<bool>((ref) => false);
