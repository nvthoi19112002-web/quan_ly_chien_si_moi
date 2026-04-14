// GENERATED CODE - DO NOT MODIFY BY HAND

part of '11_mang_xa_hoi_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class MangXaHoiModel extends $MangXaHoiModel
    with RealmEntity, RealmObjectBase, RealmObject {
  MangXaHoiModel(
    ObjectId id,
    String nenTang,
    String taiKhoan, {
    String? ghiChu,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'nenTang', nenTang);
    RealmObjectBase.set(this, 'taiKhoan', taiKhoan);
    RealmObjectBase.set(this, 'ghiChu', ghiChu);
  }

  MangXaHoiModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get nenTang => RealmObjectBase.get<String>(this, 'nenTang') as String;
  @override
  set nenTang(String value) => RealmObjectBase.set(this, 'nenTang', value);

  @override
  String get taiKhoan =>
      RealmObjectBase.get<String>(this, 'taiKhoan') as String;
  @override
  set taiKhoan(String value) => RealmObjectBase.set(this, 'taiKhoan', value);

  @override
  String? get ghiChu => RealmObjectBase.get<String>(this, 'ghiChu') as String?;
  @override
  set ghiChu(String? value) => RealmObjectBase.set(this, 'ghiChu', value);

  @override
  Stream<RealmObjectChanges<MangXaHoiModel>> get changes =>
      RealmObjectBase.getChanges<MangXaHoiModel>(this);

  @override
  Stream<RealmObjectChanges<MangXaHoiModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<MangXaHoiModel>(this, keyPaths);

  @override
  MangXaHoiModel freeze() => RealmObjectBase.freezeObject<MangXaHoiModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'nenTang': nenTang.toEJson(),
      'taiKhoan': taiKhoan.toEJson(),
      'ghiChu': ghiChu.toEJson(),
    };
  }

  static EJsonValue _toEJson(MangXaHoiModel value) => value.toEJson();
  static MangXaHoiModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'nenTang': EJsonValue nenTang,
        'taiKhoan': EJsonValue taiKhoan,
      } =>
        MangXaHoiModel(
          fromEJson(id),
          fromEJson(nenTang),
          fromEJson(taiKhoan),
          ghiChu: fromEJson(ejson['ghiChu']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(MangXaHoiModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, MangXaHoiModel, 'MangXaHoiModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('nenTang', RealmPropertyType.string),
      SchemaProperty('taiKhoan', RealmPropertyType.string),
      SchemaProperty('ghiChu', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
