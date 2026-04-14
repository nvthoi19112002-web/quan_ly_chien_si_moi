// lib/server/handlers/data_receiver_handler.dart

import 'dart:async';
import 'dart:convert';

import 'package:shelf/shelf.dart';

// Import tất cả Models cần thiết
import '../../core/accessors/unit_accessor.dart';
import '../../data/models/01_can_bo_model.dart';
// ... Import các Models phụ khác

import '../../data/models/02_unit_model.dart';
import '../../data/repositories/can_bo_repository.dart';

// -------------------------------------------------------------
// I. CẤU TRÚC HÀNG ĐỢI (QUEUE STRUCTURE)
// -------------------------------------------------------------

/// Định nghĩa một đối tượng DataPacket để đưa vào Queue
class DataPacket {
  final String modelType;
  final Map<String, dynamic> rawData;
  //final CanBoRepository repository;

  DataPacket({
    required this.modelType,
    required this.rawData,
    //required this.repository,
  });
}

// 🌟 StreamController đóng vai trò là Hàng đợi (Queue) 🌟
final StreamController<DataPacket> _dataQueueController =
    StreamController<DataPacket>.broadcast();

// Biến cờ để đảm bảo queue chỉ được khởi động một lần
bool _isQueueProcessorRunning = false;

// -------------------------------------------------------------
// III. HÀM XỬ LÝ TUẦN TỰ HÀNG ĐỢI
// -------------------------------------------------------------

/// Bắt đầu lắng nghe và xử lý tuần tự các gói dữ liệu từ queue
void _startProcessingQueue(
    CanBoRepository repository, void Function() onDbWriteSuccess) {
  if (_isQueueProcessorRunning) {
    return;
  }
  _isQueueProcessorRunning = true;
  print('✅ [Queue] Bộ xử lý hàng đợi đã khởi động.');

  // Lắng nghe Stream Controller
  _dataQueueController.stream.listen((packet) async {
    try {
      // 1. Chuyển đổi JSON thô thành đối tượng Model (Unmanaged)
      final dynamic unmanagedModel =
          _mapJsonToModel(packet.modelType, packet.rawData);

      // 2. Xử lý lưu trữ (luôn được thực hiện tuần tự)
      repository.createCanBoByObject(unmanagedModel);
      onDbWriteSuccess();

      print('✅ [DB Success] Đã lưu thành công ${packet.modelType} vào Realm.');
    } catch (e) {
      print('❌ [DB Error] Lỗi khi xử lý lưu trữ ${packet.modelType}: $e');
      // Thêm logic ghi log lỗi chi tiết hơn tại đây
    }
  });
}

// 1. ĐỊNH NGHĨA ÁNH XẠ: Liên kết tên Model với hàm factory _fromEJson
// Tên hàm factory có thể khác tùy thuộc vào phiên bản Realm, thường là:
// YourModel.fromEJson(data) HOẶC YourModel._fromEJson(data)
// Tôi giả định hàm là fromEJson nếu không có dấu gạch dưới, hoặc sử dụng fromEJson
// nếu bạn có định nghĩa nó trong Model
typedef ModelFromJsonFactory = dynamic Function(Map<String, dynamic> data);

// Cần tạo ánh xạ này cho tất cả các Models bạn muốn nhận
final Map<String, ModelFromJsonFactory> modelFactories = {
  'CanBoModel': (data) => CanBoModelEJson.fromEJsonPublic(data)
};

/// Ánh xạ JSON thô sang đối tượng Realm Model bằng phương thức factory tự sinh (_fromEJson).
dynamic _mapJsonToModel(String modelType, Map<String, dynamic> data) {
  final factory = modelFactories[modelType];

  if (factory == null) {
    throw Exception(
        'Model Type "$modelType" chưa được ánh xạ trong modelFactories.');
  }

  // 2. TÁI TẠO MODEL TỪ DỮ LIỆU JSON
  // Gọi hàm factory đã ánh xạ, tận dụng Realm EJSON
  return factory(data);
}

// -------------------------------------------------------------
// Hàm xử lý chính (Handler cho POST /api/save-data) - KHÔNG ĐỔI
// -------------------------------------------------------------
Future<Response> saveDataHandler(Request request, CanBoRepository repository,
    void Function() onDbWriteSuccess) async {
  try {
    // Đảm bảo bộ xử lý queue luôn chạy
    if (!_isQueueProcessorRunning) {
      _startProcessingQueue(repository, onDbWriteSuccess);
    }
    // ⭐️ BẮT BUỘC: UnitModel phải có giá trị
    final UnitModel? currentUnit = UnitAccessor.currentUnit;

    if (currentUnit == null) {
      // Trả lại lỗi hoặc yêu cầu Client chờ và thử lại.
      return Response.badRequest(body: 'ERROR: Desktop chưa sẵn sàng.');
    }
    // 1. Đọc và giải mã Body
    final String requestBody = await request.readAsString();
    final Map<String, dynamic> receivedData = jsonDecode(requestBody);

    final String modelType = receivedData['modelType'] as String;
    final Map<String, dynamic> rawData =
        receivedData['data'] as Map<String, dynamic>;
    print('✅ Server nhận dữ liệu: Model Type = $modelType');
    // 2. TẠO GÓI DỮ LIỆU và thêm vào Hàng đợi
    final packet = DataPacket(
      modelType: modelType,
      rawData: rawData,
    );
    _dataQueueController.sink.add(packet);

    // 4. Trả lời Client Mobile (HTTP 200 OK)
    return Response.ok(
        jsonEncode(
            {'status': 'success', 'message': '$modelType received and saved.'}),
        headers: {'Content-Type': 'application/json'});
  } catch (e) {
    print('❌ Lỗi xử lý dữ liệu từ Mobile: $e');
    // 5. Trả lời Client Mobile (HTTP 500 Internal Server Error)
    return Response.internalServerError(
        body: jsonEncode(
            {'status': 'error', 'message': 'Failed to process data: $e'}),
        headers: {'Content-Type': 'application/json'});
  }
}
