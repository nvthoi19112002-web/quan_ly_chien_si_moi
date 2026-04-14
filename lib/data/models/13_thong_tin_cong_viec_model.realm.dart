// GENERATED CODE - DO NOT MODIFY BY HAND

part of '13_thong_tin_cong_viec_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinCongViecModel extends $ThongTinCongViecModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinCongViecModel(
    ObjectId id,
    String congViec,
    bool lamAnXa,
    double thuNhap, {
    String? nangKhieu,
    String? moTaNangKhieu,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'congViec', congViec);
    RealmObjectBase.set(this, 'lamAnXa', lamAnXa);
    RealmObjectBase.set(this, 'thuNhap', thuNhap);
    RealmObjectBase.set(this, 'nangKhieu', nangKhieu);
    RealmObjectBase.set(this, 'moTaNangKhieu', moTaNangKhieu);
  }

  ThongTinCongViecModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get congViec =>
      RealmObjectBase.get<String>(this, 'congViec') as String;
  @override
  set congViec(String value) => RealmObjectBase.set(this, 'congViec', value);

  @override
  bool get lamAnXa => RealmObjectBase.get<bool>(this, 'lamAnXa') as bool;
  @override
  set lamAnXa(bool value) => RealmObjectBase.set(this, 'lamAnXa', value);

  @override
  double get thuNhap => RealmObjectBase.get<double>(this, 'thuNhap') as double;
  @override
  set thuNhap(double value) => RealmObjectBase.set(this, 'thuNhap', value);

  @override
  String? get nangKhieu =>
      RealmObjectBase.get<String>(this, 'nangKhieu') as String?;
  @override
  set nangKhieu(String? value) => RealmObjectBase.set(this, 'nangKhieu', value);

  @override
  String? get moTaNangKhieu =>
      RealmObjectBase.get<String>(this, 'moTaNangKhieu') as String?;
  @override
  set moTaNangKhieu(String? value) =>
      RealmObjectBase.set(this, 'moTaNangKhieu', value);

  @override
  Stream<RealmObjectChanges<ThongTinCongViecModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinCongViecModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinCongViecModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinCongViecModel>(this, keyPaths);

  @override
  ThongTinCongViecModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinCongViecModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'congViec': congViec.toEJson(),
      'lamAnXa': lamAnXa.toEJson(),
      'thuNhap': thuNhap.toEJson(),
      'nangKhieu': nangKhieu.toEJson(),
      'moTaNangKhieu': moTaNangKhieu.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinCongViecModel value) => value.toEJson();
  static ThongTinCongViecModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'congViec': EJsonValue congViec,
        'lamAnXa': EJsonValue lamAnXa,
        'thuNhap': EJsonValue thuNhap,
      } =>
        ThongTinCongViecModel(
          fromEJson(id),
          fromEJson(congViec),
          fromEJson(lamAnXa),
          fromEJson(thuNhap),
          nangKhieu: fromEJson(ejson['nangKhieu']),
          moTaNangKhieu: fromEJson(ejson['moTaNangKhieu']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinCongViecModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, ThongTinCongViecModel,
        'ThongTinCongViecModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('congViec', RealmPropertyType.string),
      SchemaProperty('lamAnXa', RealmPropertyType.bool),
      SchemaProperty('thuNhap', RealmPropertyType.double),
      SchemaProperty('nangKhieu', RealmPropertyType.string, optional: true),
      SchemaProperty('moTaNangKhieu', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
