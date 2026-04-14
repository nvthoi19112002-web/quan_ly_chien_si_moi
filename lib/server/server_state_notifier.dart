// lib/server/server_state_notifier.dart

import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../data/repositories/can_bo_repository.dart';
import '../features/can_bo_management/application/can_bo_list_notifier.dart';
import 'desktop_server.dart';

// 1. Định nghĩa State Notifier
class ServerStateNotifier extends StateNotifier<bool> {
  // Trạng thái: True nếu Server đang chạy, False nếu đã dừng
  ServerStateNotifier(this._repository, this._ref) : super(false);
  final Ref _ref; // Lưu trữ Ref để sử dụng invalidate/read

  final CanBoRepository _repository;
  // Giữ tham chiếu đến Server đang chạy để có thể dừng nó
  HttpServer? _serverInstance;

  // Hàm khởi động Server
  Future<void> startServer() async {
    if (state) return; // Đã chạy rồi
    void onDbWriteSuccess() {
      // Vô hiệu hóa Provider quản lý danh sách cán bộ để buộc nó tải lại
      _ref.invalidate(canBoListNotifierProvider);
      print('⭐ [Reload Triggered] canBoListProvider đã bị invalidate.');
    }

    try {
      // Hàm startServer (đã sửa đổi) sẽ trả về instance HttpServer
      _serverInstance = await startDesktopServer(_repository, onDbWriteSuccess);
      state = true;
      print('✅ Server Desktop đã được khởi động qua Menu.');
    } catch (e) {
      print('❌ Lỗi khởi động Server: $e');
      state = false;
    }
  }

  // Hàm dừng Server
  Future<void> stopServer() async {
    if (!state || _serverInstance == null) return; // Đã dừng rồi

    await _serverInstance!.close(force: true); // Dừng Server
    _serverInstance = null;
    state = false;
    print('🛑 Server Desktop đã được dừng qua Menu.');
    // TODO: Thêm logic dừng phát sóng mDNS/Bonsoir nếu bạn quyết định dùng lại
  }
}

// 2. Định nghĩa Provider
final serverStateProvider =
    StateNotifierProvider<ServerStateNotifier, bool>((ref) {
  // Lấy Repository để truyền vào Notifier
  final repository = ref.watch(canBoRepositoryProvider);
  return ServerStateNotifier(repository, ref);
});
