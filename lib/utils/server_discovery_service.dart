// lib/utils/server_discovery_service.dart (Sử dụng lại logic Quét IP)

import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:network_info_plus/network_info_plus.dart';

// Hằng số cổng và endpoint kiểm tra
const int kServerPort = 8080;
const String kPingEndpoint = '/api/ping';

class ServerDiscoveryService {
  static String? foundDesktopIp;

  static String? get desktopIp => foundDesktopIp;

  static String? _getNetworkBase(String? localIp) {
    if (localIp == null) return null;
    final parts = localIp.split('.');
    if (parts.length == 4) {
      return '${parts[0]}.${parts[1]}.${parts[2]}.';
    }
    return null;
  }

  /// Quét dải IP và kiểm tra HTTP Ping để tìm Server Desktop
  static Future<bool> discoverServer() async {
    foundDesktopIp = null;
    print(
        '🟡 Đang bắt đầu quét mạng LAN để tìm Server Desktop (Sử dụng Quét IP HTTP)...');

    final info = NetworkInfo();
    final localIp = await info.getWifiIP();
    final networkBase = _getNetworkBase(localIp);

    if (networkBase == null) {
      print('❌ Lỗi: Không thể xác định dải mạng cục bộ.');
      return false;
    }

    // Tạo một danh sách các IP cần kiểm tra (1 -> 254)
    final List<String> ipAddressesToScan =
        List.generate(254, (i) => networkBase + (i + 1).toString());

    final Completer<String> completer = Completer<String>();
    int maxConcurrentScans = 30;

    // Quét từng IP trong dải
    await Future.wait(ipAddressesToScan.map((ip) async {
      await Future.delayed(Duration(
          milliseconds:
              (ipAddressesToScan.indexOf(ip) ~/ maxConcurrentScans) * 50));

      if (completer.isCompleted) return;

      final url = Uri.http('$ip:$kServerPort', kPingEndpoint);

      try {
        final response =
            await http.get(url).timeout(const Duration(milliseconds: 5000));

        // Kiểm tra Server Desktop
        if (response.statusCode == 200 &&
            response.body.contains('QLCS-Server')) {
          if (!completer.isCompleted) {
            completer.complete(ip);
          }
        }
        // ignore: empty_catches
      } catch (e) {}
    }));

    try {
      final ip = await completer.future.timeout(const Duration(seconds: 10));
      foundDesktopIp = ip;
      print('✅ Đã tìm thấy Server Desktop tại IP: $ip');
      return true;
    } on TimeoutException {
      print('❌ Timeout: Không tìm thấy Server Desktop.');
      foundDesktopIp = null;
      return false;
    } catch (e) {
      print('❌ Lỗi quét IP: $e');
      return false;
    }
  }
}
