// lib/services/address_service.dart

import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:collection/collection.dart';

import '../../data/models/commune_model.dart';
import '../../data/models/province_model.dart';
import 'address_mapping_service.dart';
import 'old_address_service.dart'; // Import Service Cũ

class AddressService {
  static final AddressService _instance = AddressService._internal();
  factory AddressService() => _instance;
  AddressService._internal();

  bool _isLoaded = false;

  // Dữ liệu mới (tinh gọn)
  List<ProvinceModel> _allProvinces = [];
  List<CommuneModel> _allCommunes = [];
  Map<String, List<CommuneModel>> _communesByProvince = {};

  List<ProvinceModel> getAllProvinces() => _allProvinces;

  Future<void> loadAddressData() async {
    if (_isLoaded) return;

    try {
      // 1. Tải dữ liệu Tỉnh/Thành phố mới (province.json)
      final String provinceJson =
          await rootBundle.loadString('assets/province.json');
      final Map<String, dynamic> provinceMap = json.decode(provinceJson);
      _allProvinces = provinceMap.values
          .map((pJson) => ProvinceModel.fromJson(pJson as Map<String, dynamic>))
          .toList();

      // 2. Tải dữ liệu Xã/Phường mới (ward.json)
      final String communeJson =
          await rootBundle.loadString('assets/ward.json');
      final Map<String, dynamic> communeMap = json.decode(communeJson);
      _allCommunes = communeMap.values
          .map((cJson) => CommuneModel.fromJson(cJson as Map<String, dynamic>))
          .toList();

      // 3. Xây dựng Map tra cứu: Tỉnh Code -> List<CommuneModel>
      // Lưu ý: Cần package:collection cho groupListsBy
      _communesByProvince =
          _allCommunes.groupListsBy((commune) => commune.parentCode);

      // 4. Tải dữ liệu Mapping và Dữ liệu Cũ
      await addressMappingService.loadMappingData();
      await oldAddressService.loadOldAddressData();

      _isLoaded = true;
      print('✅ Đã tải thành công toàn bộ dữ liệu hành chính mới và cũ.');
    } catch (e) {
      print('❌ Lỗi tải dữ liệu hành chính: $e');
    }
  }

  // Lấy danh sách Xã/Phường thuộc Tỉnh (dựa trên Code)
  List<CommuneModel> getCommunesByProvinceCode(String provinceCode) {
    return _communesByProvince[provinceCode] ?? [];
  }

  /// Hàm chuyển đổi địa chỉ cũ (chỉ cần Ward ID) sang địa chỉ mới tinh gọn.
  Map<String, String>? getNewAddress(String oldWardId) {
    return addressMappingService.mapOldWardToNew(oldWardId);
  }

  /// Lấy Code Tỉnh/Thành phố dựa trên Tên
  String? getProvinceCodeByName(String name) {
    if (name.isEmpty) return null;
    final normalizedName = name.trim().toLowerCase();

    final province = _allProvinces.firstWhereOrNull(
      (p) => p.name.trim().toLowerCase() == normalizedName,
    );

    return province?.code;
  }

  /// Lấy Code Xã/Phường dựa trên Tên Xã/Phường và Mã Tỉnh/Thành phố
  /// (Cần provinceCode vì tên Xã/Phường có thể bị trùng giữa các tỉnh)
  String? getCommuneCodeByName(String communeName, String provinceCode) {
    if (communeName.isEmpty || provinceCode.isEmpty) return null;
    final normalizedName = communeName.trim().toLowerCase();

    // 1. Lấy danh sách xã/phường thuộc tỉnh đó
    final communes = getCommunesByProvinceCode(provinceCode);

    // 2. Tìm xã/phường theo tên
    final commune = communes.firstWhereOrNull(
      // Lưu ý: Tên bạn tìm kiếm cần phải khớp với tên trong file JSON (ví dụ: "Xã A" hoặc "Phường B")
      (c) => c.name.trim().toLowerCase() == normalizedName,
    );

    return commune?.code;
  }

  /// Hàm nội bộ loại bỏ các tiền tố (prefix) hành chính phổ biến
  String _normalizeName(String name) {
    if (name.isEmpty) return '';

    // Chuẩn hóa tên: cắt bỏ tiền tố và làm sạch
    final cleanedName = name
        .trim()
        .toLowerCase()
        // Loại bỏ các tiền tố Tỉnh/Thành phố
        .replaceAll(RegExp(r'^(tỉnh|thành phố)\s+'), '')
        // Loại bỏ các tiền tố Quận/Huyện/Thành phố thuộc Tỉnh/Thị xã (cần cho logic mapping)
        .replaceAll(RegExp(r'^(quận|huyện|thành phố|thị xã)\s+'), '')
        // Loại bỏ các tiền tố Phường/Xã/Thị trấn
        .replaceAll(RegExp(r'^(phường|xã|thị trấn)\s+'), '')
        // Loại bỏ khoảng trắng thừa sau khi cắt
        .trim();

    return cleanedName;
  }

  /// Tìm ProvinceModel dựa trên Tên (có xử lý tiền tố)
  ProvinceModel? findProvinceByName(String name) {
    if (name.isEmpty) return null;
    final normalizedName = (name.toLowerCase().trim());
    final normalizedNameTinh = 'tỉnh $normalizedName';

    if (normalizedName.isEmpty) return null;

    return _allProvinces.firstWhereOrNull(
      (p) =>
          (p.name.toLowerCase().trim()) == normalizedName ||
          (p.name.toLowerCase().trim()) == normalizedNameTinh,
    );
  }

  /// Lấy CommuneModel dựa trên Tên Xã/Phường (có xử lý tiền tố) và Mã Tỉnh/Thành phố
  CommuneModel? getCommuneByName(String communeName, String provinceCode) {
    if (communeName.isEmpty || provinceCode.isEmpty) return null;
    final normalizedName = (communeName.toLowerCase().trim());
    final normalizedNamePhuong = 'phường $communeName';
    final normalizedNameXa = 'xã $communeName';

    if (normalizedName.isEmpty) return null;

    // 1. Lấy danh sách xã/phường thuộc tỉnh đó
    final communes = getCommunesByProvinceCode(provinceCode);

    // 2. Tìm xã/phường theo tên đã được chuẩn hóa
    final commune = communes.firstWhereOrNull(
      (c) =>
          (c.name.toLowerCase().trim()) == normalizedName ||
          (c.name.toLowerCase().trim()) == normalizedNamePhuong ||
          (c.name.toLowerCase().trim()) == normalizedNameXa,
    );

    return commune;
  }

  /// ⭐️ Tìm ProvinceModel mới dựa trên Mã (ID) ⭐️
  ProvinceModel? findProvinceByCode(String code) {
    if (code.isEmpty) return null;
    // Giả định _allProvinces là List<ProvinceModel>
    return _allProvinces.firstWhereOrNull((p) => p.code == code);
  }

  /// ⭐️ Tìm CommuneModel mới dựa trên Mã (ID) ⭐️
  CommuneModel? findCommuneByCode(String code) {
    if (code.isEmpty) return null;
    // Giả định _allCommunes là List<CommuneModel>
    return _allCommunes.firstWhereOrNull((c) => c.code == code);
  }
}

final addressService = AddressService();
