// lib/server/connection_state_notifier.dart (Mobile)

import 'package:flutter_riverpod/legacy.dart';

import '../utils/server_discovery_service.dart';

// 1. Định nghĩa State Notifier
// State: String? - IP đã tìm thấy (hoặc null)
class ConnectionStateNotifier extends StateNotifier<String?> {
  ConnectionStateNotifier() : super(ServerDiscoveryService.desktopIp);

  Future<void> connectToServer() async {
    // Đặt trạng thái tạm thời để báo đang tìm kiếm
    state = 'SEARCHING';

    final success = await ServerDiscoveryService.discoverServer();

    if (success && ServerDiscoveryService.desktopIp != null) {
      state = ServerDiscoveryService.desktopIp;
      print('✅ Kết nối thành công qua Menu.');
    } else {
      state = null; // Tìm kiếm thất bại
      print('❌ Tìm kiếm thất bại.');
    }
  }

  void disconnect() {
    ServerDiscoveryService.foundDesktopIp = null;
    state = null;
  }
}

// 2. Định nghĩa Provider
final connectionStateProvider =
    StateNotifierProvider<ConnectionStateNotifier, String?>((ref) {
  return ConnectionStateNotifier();
});
