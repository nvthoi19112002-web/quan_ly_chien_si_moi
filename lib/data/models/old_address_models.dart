// lib/models/old_address_models.dart

class WardOldModel {
  final String code;
  final String name;
  final String parentCode; // Mã Huyện/Quận cũ
  WardOldModel.fromJson(Map<String, dynamic> json)
      : code = json['code'].toString(),
        name = json['name_with_type'] as String,
        parentCode = json['parent_code'].toString();
}

class DistrictOldModel {
  final String code;
  final String name;
  final String parentCode; // Mã Tỉnh/Thành phố cũ
  DistrictOldModel.fromJson(Map<String, dynamic> json)
      : code = json['code'].toString(),
        name = json['name_with_type'] as String,
        parentCode = json['parent_code'].toString();
}

class ProvinceOldModel {
  final String code;
  final String name;
  ProvinceOldModel.fromJson(Map<String, dynamic> json)
      : code = json['code'].toString(),
        name = json['name_with_type'] as String;
}
