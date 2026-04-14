// lib/server/desktop_server_starter.dart (Đã đơn giản hóa)

import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

import '../data/repositories/can_bo_repository.dart';
import 'handlers/data_receiver_handler.dart';
// ... (Các imports khác) ...

// --- CONSTANTS ---
const int kServerPort = 8080;
const String kPingEndpoint = '/api/ping';

// --- KHÔNG CẦN CÁC HÀM HỖ TRỢ mDNS NỮA ---

/// Khởi động Server HTTP trong nền.
Future<HttpServer?> startDesktopServer(
    CanBoRepository repository, void Function() onDbWriteSuccess) async {
  // 1. Định nghĩa Router (Thêm endpoint kiểm tra)
  final _router = Router()
    // Endpoint để Mobile Client xác nhận Server: Cần phải phản hồi JSON
    ..get(
        kPingEndpoint,
        (Request request) => Response.ok(
            '{"status": "ok", "service": "QLCS-Server"}',
            headers: {'Content-Type': 'application/json'}))

    // Endpoint xử lý dữ liệu (giữ nguyên)
    ..post(
        '/api/save-data',
        (Request request) =>
            saveDataHandler(request, repository, onDbWriteSuccess));

  try {
    // 2. Khởi động Server HTTP
    final server =
        await io.serve(_router, InternetAddress.anyIPv4, kServerPort);
    print(
        '✅ HTTP Server đang chạy tại http://${server.address.host}:${server.port}');
    return server;
    // 3. KHÔNG CẦN KHỞI ĐỘNG mDNS
  } catch (e) {
    print('❌ Lỗi khởi động Desktop Server: $e');
    return null;
  }
}
