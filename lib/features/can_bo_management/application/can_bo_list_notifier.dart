// lib/data/notifiers/can_bo_list_notifier.dart

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';

import '../../../data/models/01_can_bo_model.dart';
import '../../../data/models/02_unit_model.dart';
import '../../../data/repositories/can_bo_repository.dart';
import '../../../utils/database/realm_service.dart';

// ====================================================================
// 1. Provider cho Repository (Dependency Injection)
// ====================================================================

// Giả định bạn có một Provider cung cấp instance RealmService đã được mở
final realmServiceProvider = Provider<RealmService>((ref) {
  return RealmService();
});

// Provider cho Repository, sử dụng RealmService instance
final canBoRepositoryProvider = Provider<CanBoRepository>((ref) {
  final realmService = ref.watch(realmServiceProvider);
  return CanBoRepository(realmService);
});

// ====================================================================
// 2. StateNotifier & Provider cho Danh sách chiến sĩ
// ====================================================================

/// State đại diện cho danh sách chiến sĩ. Sử dụng AsyncValue cho trạng thái tải/lỗi.
class CanBoListNotifier
    extends StateNotifier<AsyncValue<RealmResults<CanBoModel>>> {
  StreamSubscription<RealmResultsChanges<CanBoModel>>? _subscription;
  final CanBoRepository _repository;

  CanBoListNotifier(this._repository) : super(const AsyncValue.loading()) {
    _loadCanBoList();
  }

  RealmResults<CanBoModel> getCanBosByUnit(UnitModel unit) {
    return _repository.getCanBosByUnit(unit);
  }

  /// Khởi tạo và theo dõi danh sách chiến sĩ từ Realm
  void _loadCanBoList() {
    try {
      final results = _repository.getAllCanBos();

      // 2. HỦY SUBSCRIPTION CŨ NẾU CÓ
      _subscription?.cancel();

      // 3. GÁN SUBSCRIPTION MỚI
      _subscription = results.changes.listen((changes) {
        // Realm tự động kiểm tra tính bất đồng bộ, nhưng việc quản lý subscription là cần thiết
        state = AsyncValue.data(results);
        print('✅ [Realm Update] UI sẽ được kích hoạt tải lại.');
      });

      _subscription!.onError((error, stackTrace) {
        state = AsyncValue.error(error, stackTrace);
      });

      // 4. Cập nhật trạng thái ban đầu (nếu có dữ liệu)
      state = AsyncValue.data(results);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      print('Lỗi load danh sách: $e');
    }
  }

  /// Thêm hoặc Cập nhật một chiến sĩ.
  Future<void> saveCanBoDetail(CanBoModel canBo) async {
    try {
      _repository.saveCanBoDetail(canBo);
      // State sẽ tự động cập nhật nhờ listener RealmResults.changes
    } catch (e) {
      // Có thể xử lý lỗi và hiển thị thông báo toast/snackbar ở đây
      print('Lỗi lưu chiến sĩ: $e');
    }
  }

  /// Thêm hoặc Cập nhật một chiến sĩ.
  Future<void> updateCanBo(CanBoModel canBo) async {
    try {
      _repository.updateCanBo(canBo: canBo);
      // State sẽ tự động cập nhật nhờ listener RealmResults.changes
    } catch (e) {
      // Có thể xử lý lỗi và hiển thị thông báo toast/snackbar ở đây
      print('Lỗi lưu chiến sĩ: $e');
    }
  }

  /// Xóa một chiến sĩ.
  Future<void> deleteCanBo(CanBoModel canBo) async {
    try {
      _repository.deleteCanBoById(canBo.id);
      // State sẽ tự động cập nhật
    } catch (e) {
      print('Lỗi xóa chiến sĩ: $e');
    }
  }

  Future<void> deleteCanBosByIds(List<String> ids) async {
    try {
      _repository.deleteCanBosByIds(ids);
      // State sẽ tự động cập nhật
    } catch (e) {
      print('Lỗi xóa chiến sĩ: $e');
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

// Provider để cung cấp CanBoListNotifier
final canBoListNotifierProvider = StateNotifierProvider<CanBoListNotifier,
    AsyncValue<RealmResults<CanBoModel>>>((ref) {
  final repository = ref.watch(canBoRepositoryProvider);
  return CanBoListNotifier(repository);
});
