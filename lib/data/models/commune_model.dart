// lib/models/commune_model.dart

class CommuneModel {
  final String code;
  final String name;
  final String parentCode; // Mã Tỉnh/Thành phố mới

  CommuneModel(
      {required this.code, required this.name, required this.parentCode});

  factory CommuneModel.fromJson(Map<String, dynamic> json) {
    return CommuneModel(
      code: json['code'].toString(),
      name: json['name_with_type'] as String,
      parentCode: json['parent_code'].toString(),
    );
  }
}
