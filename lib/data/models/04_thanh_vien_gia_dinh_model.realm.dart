// GENERATED CODE - DO NOT MODIFY BY HAND

part of '04_thanh_vien_gia_dinh_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThanhVienGiaDinhModel extends $ThanhVienGiaDinhModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThanhVienGiaDinhModel(
    ObjectId id,
    String hoTen,
    String quanHe,
    bool daMat, {
    String? ngaySinh,
    String? ngheNghiep,
    String? thoiGianMat,
    String? soDienThoai,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hoTen', hoTen);
    RealmObjectBase.set(this, 'quanHe', quanHe);
    RealmObjectBase.set(this, 'ngaySinh', ngaySinh);
    RealmObjectBase.set(this, 'ngheNghiep', ngheNghiep);
    RealmObjectBase.set(this, 'daMat', daMat);
    RealmObjectBase.set(this, 'thoiGianMat', thoiGianMat);
    RealmObjectBase.set(this, 'soDienThoai', soDienThoai);
  }

  ThanhVienGiaDinhModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get hoTen => RealmObjectBase.get<String>(this, 'hoTen') as String;
  @override
  set hoTen(String value) => RealmObjectBase.set(this, 'hoTen', value);

  @override
  String get quanHe => RealmObjectBase.get<String>(this, 'quanHe') as String;
  @override
  set quanHe(String value) => RealmObjectBase.set(this, 'quanHe', value);

  @override
  String? get ngaySinh =>
      RealmObjectBase.get<String>(this, 'ngaySinh') as String?;
  @override
  set ngaySinh(String? value) => RealmObjectBase.set(this, 'ngaySinh', value);

  @override
  String? get ngheNghiep =>
      RealmObjectBase.get<String>(this, 'ngheNghiep') as String?;
  @override
  set ngheNghiep(String? value) =>
      RealmObjectBase.set(this, 'ngheNghiep', value);

  @override
  bool get daMat => RealmObjectBase.get<bool>(this, 'daMat') as bool;
  @override
  set daMat(bool value) => RealmObjectBase.set(this, 'daMat', value);

  @override
  String? get thoiGianMat =>
      RealmObjectBase.get<String>(this, 'thoiGianMat') as String?;
  @override
  set thoiGianMat(String? value) =>
      RealmObjectBase.set(this, 'thoiGianMat', value);

  @override
  String? get soDienThoai =>
      RealmObjectBase.get<String>(this, 'soDienThoai') as String?;
  @override
  set soDienThoai(String? value) =>
      RealmObjectBase.set(this, 'soDienThoai', value);

  @override
  Stream<RealmObjectChanges<ThanhVienGiaDinhModel>> get changes =>
      RealmObjectBase.getChanges<ThanhVienGiaDinhModel>(this);

  @override
  Stream<RealmObjectChanges<ThanhVienGiaDinhModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThanhVienGiaDinhModel>(this, keyPaths);

  @override
  ThanhVienGiaDinhModel freeze() =>
      RealmObjectBase.freezeObject<ThanhVienGiaDinhModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'hoTen': hoTen.toEJson(),
      'quanHe': quanHe.toEJson(),
      'ngaySinh': ngaySinh.toEJson(),
      'ngheNghiep': ngheNghiep.toEJson(),
      'daMat': daMat.toEJson(),
      'thoiGianMat': thoiGianMat.toEJson(),
      'soDienThoai': soDienThoai.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThanhVienGiaDinhModel value) => value.toEJson();
  static ThanhVienGiaDinhModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'hoTen': EJsonValue hoTen,
        'quanHe': EJsonValue quanHe,
        'daMat': EJsonValue daMat,
      } =>
        ThanhVienGiaDinhModel(
          fromEJson(id),
          fromEJson(hoTen),
          fromEJson(quanHe),
          fromEJson(daMat),
          ngaySinh: fromEJson(ejson['ngaySinh']),
          ngheNghiep: fromEJson(ejson['ngheNghiep']),
          thoiGianMat: fromEJson(ejson['thoiGianMat']),
          soDienThoai: fromEJson(ejson['soDienThoai']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThanhVienGiaDinhModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, ThanhVienGiaDinhModel,
        'ThanhVienGiaDinhModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hoTen', RealmPropertyType.string),
      SchemaProperty('quanHe', RealmPropertyType.string),
      SchemaProperty('ngaySinh', RealmPropertyType.string, optional: true),
      SchemaProperty('ngheNghiep', RealmPropertyType.string, optional: true),
      SchemaProperty('daMat', RealmPropertyType.bool),
      SchemaProperty('thoiGianMat', RealmPropertyType.string, optional: true),
      SchemaProperty('soDienThoai', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
