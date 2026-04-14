// lib/utils/data_sender.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:realm/realm.dart';
// Import Service Discovery mới
import 'server_discovery_service.dart';

// ------------------------------------------------------------------
// HÀM ENCODER (Giữ nguyên)
// ------------------------------------------------------------------

/// Hàm chuyển đổi chung để xử lý các đối tượng không phải JSON-safe.
dynamic _encoder(dynamic item) {
  if (item is ObjectId) {
    return item.hexString; // Chuyển ObjectId thành String an toàn
  }
  if (item is DateTime) {
    return item.toIso8601String(); // Chuyển DateTime thành chuỗi ISO 8601
  }
  if (item is RealmObject || item is RealmList) {
    return item is RealmList ? item.toList() : null;
  }
  return item;
}

// ------------------------------------------------------------------
// HÀM GỬI DỮ LIỆU CHÍNH (Đã sửa đổi)
// ------------------------------------------------------------------

/// Gửi dữ liệu của bất kỳ Model nào từ Mobile (Client) đến Desktop (Server).
///
/// @param model: Đối tượng Model (phải có .toJson()).
/// @param modelType: Tên class Model (ví dụ: 'CanBoModel').
Future<bool> sendDataToDesktop(dynamic model, String modelType) async {
  if (model.toEJson is! Function) {
    throw ArgumentError(
        'Model $modelType phải có phương thức toJson() được triển khai.');
  }

  // 1. LẤY HOẶC TÌM KIẾM IP SERVER
  String? desktopIp = ServerDiscoveryService.desktopIp;

  if (desktopIp == null) {
    print('⚠️ Chưa có IP Server. Bắt đầu tìm kiếm tự động...');
    final bool discovered = await ServerDiscoveryService.discoverServer();

    if (!discovered) {
      print(
          '❌ Không thể gửi dữ liệu: Không tìm thấy Server Desktop trong mạng LAN.');
      return false;
    }

    // Cập nhật IP sau khi tìm kiếm thành công
    desktopIp = ServerDiscoveryService.desktopIp;
    if (desktopIp == null) return false;
  }

  // 2. THỰC HIỆN GỬI DỮ LIỆU
  return _executeSendData(model, modelType, desktopIp);
}

// Hàm phụ để thực hiện HTTP POST
Future<bool> _executeSendData(
    dynamic model, String modelType, String ipAddress) async {
  final Map<String, dynamic> modelData = model.toEJson();
  final Map<String, dynamic> dataToSend = {
    'modelType': modelType,
    'data': modelData,
  };

  final url = Uri.http('$ipAddress:$kServerPort', '/api/save-data');

  try {
    final response = await http.post(
      url,
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      // jsonEncode sẽ gọi _encoder() để xử lý ObjectId và DateTime
      body: jsonEncode(dataToSend, toEncodable: _encoder),
    );

    if (response.statusCode == 200) {
      print('✅ Gửi dữ liệu Model $modelType thành công đến $ipAddress.');
      return true;
    } else {
      print(
          '❌ Lỗi HTTP khi gửi: Status ${response.statusCode}, Body: ${response.body}');
      return false;
    }
  } catch (e) {
    print('❌ Lỗi kết nối/gửi dữ liệu $modelType đến $ipAddress: $e');
    return false;
  }
}
