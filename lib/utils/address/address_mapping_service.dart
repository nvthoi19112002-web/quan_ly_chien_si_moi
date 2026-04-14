// lib/services/address_mapping_service.dart

import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:collection/collection.dart'; // Thêm nếu cần dùng firstWhereOrNull

// Model ánh xạ từ file mapping
class AddressMapping {
  // THÔNG TIN CŨ (Đơn vị nguồn)
  final String wardIdOld;
  final String wardNameOld; // ⭐️ BỔ SUNG
  final String districtIdOld;
  final String districtNameOld; // ⭐️ BỔ SUNG
  final String cityIdOld; // ⭐️ BỔ SUNG (Giả định có trong JSON)
  final String cityNameOld; // ⭐️ BỔ SUNG

  // THÔNG TIN MỚI (Đơn vị đích - Tinh gọn)
  final String cityIdNew;
  final String cityNameNew;
  final String wardIdNew;
  final String wardNameNew;

  AddressMapping.fromJson(Map<String, dynamic> json)
      : wardIdOld = json['ward_id_old']?.toString() ?? '',
        wardNameOld = json['ward_name_old'] as String? ?? 'N/A', // ⭐️ BỔ SUNG
        districtIdOld = json['district_id_old']?.toString() ?? '',
        districtNameOld =
            json['district_name_old'] as String? ?? 'N/A', // ⭐️ BỔ SUNG
        cityIdOld = json['city_id_old']?.toString() ?? '', // ⭐️ BỔ SUNG
        cityNameOld = json['city_name_old'] as String? ?? 'N/A', // ⭐️ BỔ SUNG

        cityIdNew = json['city_id_new']?.toString() ?? '',
        cityNameNew = json['city_name_new'] as String? ?? 'N/A',
        wardIdNew = json['ward_id_new']?.toString() ?? '',
        wardNameNew =
            json['ward_new_name'] as String? ?? 'N/A'; // Giữ nguyên key cũ
}

class AddressMappingService {
  static final AddressMappingService _instance =
      AddressMappingService._internal();
  factory AddressMappingService() => _instance;
  AddressMappingService._internal();

  Map<String, AddressMapping> _mappingData = {};
  bool _isLoaded = false;

  Future<void> loadMappingData() async {
    if (_isLoaded) return;

    try {
      final String jsonString =
          await rootBundle.loadString('assets/admin_mapping.json');
      // Giả định file mapping là một List<Map>
      final List<dynamic> jsonList = json.decode(jsonString);

      _mappingData = {
        for (var json in jsonList)
          json['ward_id_old'].toString(): AddressMapping.fromJson(json)
      };
      _isLoaded = true;
      print('✅ Tải dữ liệu mapping (${_mappingData.length} mục) thành công.');
    } catch (e) {
      print('❌ Lỗi tải dữ liệu mapping: $e');
    }
  }

  List<AddressMapping> findMappingsByNewWardId(String newWardId) {
    if (!_isLoaded) return [];
    if (newWardId.isEmpty) return [];

    // Tìm kiếm tất cả các mục mapping (values) có wardIdNew khớp với newWardId
    return _mappingData.values
        .where(
          (m) => m.wardIdNew == newWardId,
        )
        .toList();
  }

  /// Chuyển đổi ID Phường/Xã cũ sang thông tin địa chỉ mới (TINH GỌN)
  Map<String, String>? mapOldWardToNew(String oldWardId) {
    if (!_isLoaded) return null;

    final mapping = _mappingData[oldWardId];
    if (mapping == null) return null;

    return {
      'city_id_new': mapping.cityIdNew,
      'city_name_new': mapping.cityNameNew,
      'ward_id_new': mapping.wardIdNew,
      'ward_name_new': mapping.wardNameNew,

      // Gán rỗng vì cấu trúc mới tinh gọn bỏ cấp Huyện/Quận
      'district_id_new': '',
      'district_name_new': '',
    };
  }

  /* /// Tra cứu ngược: Ward MỚI -> Danh sách các Ward CŨ đã sáp nhập
  List<AddressMapping> findMappingsByNewWardId(String newWardId) {
    if (!_isLoaded) return [];

    // Tìm kiếm tất cả các mục mapping có cùng wardIdNew
    return _mappingData.values
        .where(
          (m) => m.wardIdNew == newWardId,
        )
        .toList();
  } */
}

final addressMappingService = AddressMappingService();
