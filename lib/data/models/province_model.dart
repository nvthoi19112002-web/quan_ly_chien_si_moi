// lib/models/province_model.dart

class ProvinceModel {
  final String code;
  final String name;

  ProvinceModel({required this.code, required this.name});

  factory ProvinceModel.fromJson(Map<String, dynamic> json) {
    return ProvinceModel(
      code: json['code'].toString(),
      name: json['name_with_type'] as String,
    );
  }
}
