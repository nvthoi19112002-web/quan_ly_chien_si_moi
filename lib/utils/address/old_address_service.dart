// lib/services/old_address_service.dart

import 'dart:convert';
import 'package:collection/collection.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../data/models/old_address_models.dart';

class OldAddressService {
  static final OldAddressService _instance = OldAddressService._internal();
  factory OldAddressService() => _instance;
  OldAddressService._internal();

  bool _isLoaded = false;
  // Các Map tra cứu cho dữ liệu cũ
  Map<String, ProvinceOldModel> _provinceLookup = {};
  Map<String, DistrictOldModel> _districtLookup = {};
  Map<String, WardOldModel> _wardLookup = {};

  Future<void> loadOldAddressData() async {
    if (_isLoaded) return;

    try {
      // 1. Tải và xử lý Province (tỉnh_old.json)
      final String provinceJson =
          await rootBundle.loadString('assets/province_old.json');
      final Map<String, dynamic> provinceMap = json.decode(provinceJson);
      provinceMap.forEach((code, data) {
        final province =
            ProvinceOldModel.fromJson(data as Map<String, dynamic>);
        _provinceLookup[code] = province;
      });

      // 2. Tải và xử lý District (district_old.json)
      final String districtJson =
          await rootBundle.loadString('assets/district_old.json');
      final Map<String, dynamic> districtMap = json.decode(districtJson);
      districtMap.forEach((code, data) {
        final district =
            DistrictOldModel.fromJson(data as Map<String, dynamic>);
        _districtLookup[code] = district;
      });

      // 3. Tải và xử lý Ward (ward_old.json)
      final String wardJson =
          await rootBundle.loadString('assets/ward_old.json');
      final Map<String, dynamic> wardMap = json.decode(wardJson);
      wardMap.forEach((code, data) {
        final ward = WardOldModel.fromJson(data as Map<String, dynamic>);
        _wardLookup[code] = ward;
      });

      _isLoaded = true;
      print('✅ Đã tải thành công dữ liệu hành chính cũ.');
    } catch (e) {
      print('❌ Lỗi tải dữ liệu hành chính cũ: $e');
    }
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
        // Loại bỏ các tiền tố Quận/Huyện/Thành phố thuộc Tỉnh/Thị xã
        .replaceAll(RegExp(r'^(quận|huyện|thành phố|thị xã)\s+'), '')
        // Loại bỏ các tiền tố Phường/Xã/Thị trấn
        .replaceAll(RegExp(r'^(phường|xã|thị trấn)\s+'), '')
        // Loại bỏ khoảng trắng thừa sau khi cắt
        .trim();

    return cleanedName;
  }

  /// 1. Tìm Province/Tỉnh cũ theo Tên (có xử lý tiền tố)
  ProvinceOldModel? findProvinceByName(String name) {
    if (name.isEmpty) return null;
    final normalizedName = name.toLowerCase().trim();
    final normalizedNametinh = 'tỉnh $normalizedName';
    final normalizedNameTP = 'thành phố $normalizedName';

    if (normalizedName.isEmpty) return null;

    // Tìm kiếm trong các giá trị đã tải (tên trong JSON đã là tên sạch)
    return _provinceLookup.values.firstWhereOrNull(
      (p) =>
          (p.name.toLowerCase().trim()) == normalizedName ||
          (p.name.toLowerCase().trim()) == normalizedNametinh ||
          (p.name.toLowerCase().trim()) == normalizedNameTP,
    );
  }

  /// 2. Tìm District/Huyện/Quận cũ theo Tên (có xử lý tiền tố) và Mã Tỉnh/Thành phố cũ
  DistrictOldModel? findDistrictByName(String name, String provinceCode) {
    if (name.isEmpty || provinceCode.isEmpty) return null;
    final normalizedName = (name.toLowerCase().trim());
    final normalizedNameQuan = 'quận $normalizedName';
    final normalizedNameHuyen = 'huyện $normalizedName';

    if (normalizedName.isEmpty) return null;

    // Duyệt qua các District và lọc theo provinceCode (parentCode)
    return _districtLookup.values.firstWhereOrNull(
      (d) =>
          (d.name.toLowerCase().trim()) == normalizedName ||
          (d.name.toLowerCase().trim()) == normalizedNameQuan ||
          (d.name.toLowerCase().trim()) == normalizedNameHuyen &&
              d.parentCode == provinceCode,
    );
  }

  /// 3. Tìm Ward/Xã/Phường cũ theo Tên (có xử lý tiền tố) và Mã Huyện/Quận cũ
  WardOldModel? findWardByName(String name, String provinceCode) {
    if (name.isEmpty || provinceCode.isEmpty) return null;
    final normalizedName = (name.toLowerCase().trim());
    final normalizedNamePhuong = 'phường $normalizedName';
    final normalizedNameXa = 'xã $normalizedName';

    if (normalizedName.isEmpty) return null;

    // Duyệt qua các Ward và lọc theo districtCode (parentCode)
    return _wardLookup.values.firstWhereOrNull(
      (w) =>
          (w.name.toLowerCase().trim()) == normalizedName ||
          (w.name.toLowerCase().trim()) == normalizedNamePhuong ||
          (w.name.toLowerCase().trim()) == normalizedNameXa &&
              w.parentCode == provinceCode,
    );
  }

  /// Lấy danh sách District/Huyện/Quận cũ thuộc Tỉnh (dựa trên Mã Tỉnh)
  List<DistrictOldModel> getDistrictsByProvinceCode(String provinceCode) {
    if (provinceCode.isEmpty) return [];

    // Duyệt qua các giá trị District và lọc theo provinceCode (parentCode)
    return _districtLookup.values
        .where(
          (d) => d.parentCode == provinceCode,
        )
        .toList();
  }

  /// ⭐️ Lấy toàn bộ danh sách Province (Tỉnh/TP) cũ ⭐️
  List<ProvinceOldModel> getAllProvinces() {
    if (!_isLoaded) return [];
    // Chuyển từ Map sang List và trả về
    return _provinceLookup.values.toList();
  }

  /// ⭐️ Lấy toàn bộ danh sách Ward (Xã/Phường) cũ ⭐️
  List<WardOldModel> getAllWards() {
    if (!_isLoaded) return [];
    // Chuyển từ Map sang List và trả về
    return _wardLookup.values.toList();
  }

  /// Lấy danh sách Ward/Xã/Phường cũ thuộc Tỉnh/TP (cần cho Dropdown phân cấp)
  List<WardOldModel> getWardsByProvinceCode(String provinceCode) {
    if (!_isLoaded || provinceCode.isEmpty) return [];

    return _wardLookup.values
        .where((w) => w.parentCode == provinceCode)
        .toList();
  }

  List<WardOldModel> getWardsByDistrictCode(String districtCode) {
    // 1. Kiểm tra trạng thái tải dữ liệu và đầu vào
    if (!_isLoaded || districtCode.isEmpty) return [];

    // 2. Lọc tất cả Ward/Xã/Phường có parentCode (District Code) khớp với districtCode đã cho
    // Giả định _wardLookup.values là danh sách/iterable của tất cả WardOldModel
    return _wardLookup.values
        .where((w) => w.parentCode == districtCode)
        .toList();
  }

  // Hàm tra cứu đơn giản (ví dụ)
  WardOldModel? findWardByCode(String code) => _wardLookup[code];
  DistrictOldModel? findDistrictByCode(String code) => _districtLookup[code];
  ProvinceOldModel? findProvinceByCode(String code) => _provinceLookup[code];
}

final oldAddressService = OldAddressService();
