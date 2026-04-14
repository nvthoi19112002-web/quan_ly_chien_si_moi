import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:convert/convert.dart'; // Thư viện cho Base64 Decode

// Provider để quản lý trạng thái hiển thị của trang quét (để chỉ quét 1 lần)
final isScanningProvider = StateProvider<bool>((ref) => true);
final zoomLevelProvider = StateProvider<double>((ref) => 0.0);
final torchStateProvider = StateProvider<bool>((ref) => false);

class CccdScannerPage extends ConsumerStatefulWidget {
  const CccdScannerPage({super.key});

  @override
  ConsumerState<CccdScannerPage> createState() => _CccdScannerPageState();
}

class _CccdScannerPageState extends ConsumerState<CccdScannerPage> {
  // ⭐️ KHAI BÁO CONTROLLER TẠI ĐÂY ⭐️
  late MobileScannerController controller;

  @override
  void initState() {
    super.initState();
    // ⭐️ KHỞI TẠO CONTROLLER TRONG initState ⭐️
    controller = MobileScannerController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Khởi tạo các State Provider với giá trị mặc định khi vào màn hình
      // Lệnh này chạy sau khi widget được xây dựng (build)
      ref.read(isScanningProvider.notifier).state = true;
      ref.read(zoomLevelProvider.notifier).state = 0.0;
      ref.read(torchStateProvider.notifier).state = false;
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    });
  }

  @override
  void dispose() {
    // ⭐️ QUAN TRỌNG: HỦY CONTROLLER KHI THOÁT RA ⭐️
    controller.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
      return const Center(
        child: Text('Chức năng quét CCCD chỉ khả dụng trên Mobile',
            style: TextStyle(color: Colors.red)),
      );
    }
    final isScanning = ref.watch(isScanningProvider);
    final currentZoom = ref.watch(zoomLevelProvider);
    final isTorchOn = ref.watch(torchStateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quét Mã QR CCCD'),
        backgroundColor: Colors.transparent,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. Mobile Scanner (Sử dụng controller)
          MobileScanner(
            controller: controller, // ⭐️ GÁN CONTROLLER ⭐️
            // Các thiết lập cho việc quét
            onDetect: isScanning
                ? (capture) {
                    final List<Barcode> barcodes = capture.barcodes;
                    if (barcodes.isNotEmpty) {
                      ref.read(isScanningProvider.notifier).state = false;
                      _handleCccdData(context, ref, barcodes.first.rawValue);
                      controller.stop();
                    }
                  }
                : (capture) {},
          ),

          // 2. Overlay Hướng dẫn
          Center(
            child: SizedBox(
              width: 300,
              height: 200,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green, width: 3),
                ),
                child: const Center(
                  child: Text(
                    'Đặt mã QR của CCCD vào khung',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
          ),

          // ⭐️ 3. CONTROL PANEL: Zoom và Đèn Flash ⭐️
          Positioned(
            top: MediaQuery.of(context).padding.top + 60, // Đặt dưới AppBar
            right: 10,
            child: Column(
              children: [
                // Nút Đèn Flash
                IconButton(
                  color: isTorchOn ? Colors.yellow : Colors.white,
                  icon: Icon(isTorchOn ? Icons.flash_on : Icons.flash_off),
                  onPressed: () {
                    // 1. Thay đổi trạng thái đèn flash trên camera
                    controller.toggleTorch();
                    // 2. Cập nhật trạng thái trong Riverpod
                    ref.read(torchStateProvider.notifier).state = !isTorchOn;
                  },
                  tooltip: 'Bật/Tắt đèn flash',
                ),

                // Nút Zoom In
                IconButton(
                  color: Colors.white,
                  icon: const Icon(Icons.zoom_in),
                  onPressed: () => _adjustZoom(ref, controller, true),
                  tooltip: 'Phóng to (${(currentZoom * 100).round()}%)',
                ),

                // Nút Zoom Out
                IconButton(
                  color: Colors.white,
                  icon: const Icon(Icons.zoom_out),
                  onPressed: () => _adjustZoom(ref, controller, false),
                  tooltip: 'Thu nhỏ (${(currentZoom * 100).round()}%)',
                ),
              ],
            ),
          ),

          // 4. Nút quay lại (Giữ nguyên)
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pop(true),
                icon: const Icon(Icons.close),
                label: const Text('Đóng'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ⭐️ HÀM ĐIỀU CHỈNH ZOOM ⭐️
  void _adjustZoom(
      WidgetRef ref, MobileScannerController controller, bool zoomIn) async {
    // Lấy zoom scale hiện tại (giả định 0.0 - 1.0)
    final currentScale = ref.read(zoomLevelProvider);

    // Đặt bước nhảy zoom (ví dụ: 0.1)
    const zoomStep = 0.1;

    double newScale;
    if (zoomIn) {
      newScale = (currentScale + zoomStep).clamp(0.0, 1.0);
    } else {
      newScale = (currentScale - zoomStep).clamp(0.0, 1.0);
    }

    controller.setZoomScale(newScale);
    print('Zoom Scale: $newScale');
  }
}

// -------------------------------------------------------------------
// CÁC HÀM XỬ LÝ DỮ LIỆU VÀ UI KHÁC (GIỮ NGUYÊN)
// -------------------------------------------------------------------
void _handleCccdData(BuildContext context, WidgetRef ref, String? rawData) {
// ... (Logic giải mã và trích xuất giữ nguyên) ...
  if (rawData == null || rawData.isEmpty) {
    _showErrorDialog(context, 'Không nhận dạng được mã QR.');
    return;
  }

  // 1. Giải mã Base64 thô (Dữ liệu CCCD thường được mã hóa Base64)
  String decodedText;
  try {
    // Thử giải mã Base64
    final bytes = hex.decode(rawData);
    decodedText = String.fromCharCodes(bytes);

    // Nếu không phải Base64, thử giải mã trực tiếp
  } catch (_) {
    decodedText = rawData;
  }

  print('✅ Text decode: $decodedText');
  // 2. Trích xuất dữ liệu (Cần logic chuyên sâu hơn, tạm thời chỉ gửi chuỗi)
  // Thực tế: Cần phân tích chuỗi ký tự thô (binary data) để trích xuất từng trường.
  final Map<String, dynamic> cccdData = _extractCccdFields(decodedText);

  if (cccdData.isEmpty) {
    _showErrorDialog(context,
        'Không thể trích xuất dữ liệu CCCD. Dữ liệu thô: $decodedText');
    // Bật lại trạng thái quét nếu trích xuất thất bại
    ProviderScope.containerOf(context).read(isScanningProvider.notifier).state =
        true;
    return;
  }

  // 3. Gửi dữ liệu CCCD về Server Desktop
  //final formNotifier = ref.read(canBoDetailFormNotifierProvider);
  //formNotifier.updateFromCccdScan(cccdData);
  print('✅ Cập nhật Notifier Form chính thành công.');

  // 4. Đóng màn hình quét và thông báo thành công
  Navigator.pop(context, cccdData);
  _showSuccessSnackbar(context, cccdData['HoTen'] ?? 'Dữ liệu');
}

Map<String, dynamic> _extractCccdFields(String decodedText) {
  final parts = decodedText.split('|');
  if (parts.length < 6) {
    return {};
  }

  // Giả định trật tự dữ liệu:
  return {
    'SoCCCD': parts[0].trim(),
    'HoTen': parts[2].trim(),
    'NgaySinh': _parseDateToDateTime(parts[3].trim()), // Định dạng YYYYMMDD
    'GioiTinh': parts[4].trim(),
    'DiaChi': parts[5].trim(),
    'NgayCap': _parseDateToDateTime(parts[6].trim())
  };
}

DateTime? _parseDateToDateTime(String dateStr) {
  // Dữ liệu thô từ CCCD (giả định) có dạng DDMMYYYY.
  if (dateStr.length == 8 && dateStr.contains(RegExp(r'^\d{8}$'))) {
    try {
      final day = int.parse(dateStr.substring(0, 2));
      final month = int.parse(dateStr.substring(2, 4));
      final year = int.parse(dateStr.substring(4, 8));

      // Tạo đối tượng DateTime. Dùng DateTime.tryParse để an toàn hơn.
      // Tuy nhiên, việc tạo thủ công này cho phép kiểm soát tốt hơn.
      return DateTime(year, month, day);
    } catch (e) {
      print('Lỗi parse ngày tháng: $e');
      return null;
    }
  }
  return null;
}

void _showErrorDialog(BuildContext context, String message) {
  final ref =
      ProviderScope.containerOf(context).read(isScanningProvider.notifier);

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Lỗi Quét'),
      content: Text(message),
      actions: <Widget>[
        TextButton(
          child: const Text('OK'),
          onPressed: () {
            ref.state = true; // Bật lại quét
            Navigator.of(ctx).pop(true);
          },
        ),
      ],
    ),
  );
}

void _showSuccessSnackbar(BuildContext context, String name) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
        content: Text('Quét thông tin thành công'),
        duration: Duration(seconds: 2)),
  );
}
