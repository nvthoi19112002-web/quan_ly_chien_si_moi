// GENERATED CODE - DO NOT MODIFY BY HAND

part of '06_dia_chi_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class DiaChiModel extends $DiaChiModel
    with RealmEntity, RealmObjectBase, RealmObject {
  DiaChiModel(
    ObjectId id, {
    String? loaiDiaChi,
    String? tinhCode,
    String? tinhName,
    String? xaCode,
    String? xaName,
    String? thon,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'loaiDiaChi', loaiDiaChi);
    RealmObjectBase.set(this, 'tinhCode', tinhCode);
    RealmObjectBase.set(this, 'tinhName', tinhName);
    RealmObjectBase.set(this, 'xaCode', xaCode);
    RealmObjectBase.set(this, 'xaName', xaName);
    RealmObjectBase.set(this, 'thon', thon);
  }

  DiaChiModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get loaiDiaChi =>
      RealmObjectBase.get<String>(this, 'loaiDiaChi') as String?;
  @override
  set loaiDiaChi(String? value) =>
      RealmObjectBase.set(this, 'loaiDiaChi', value);

  @override
  String? get tinhCode =>
      RealmObjectBase.get<String>(this, 'tinhCode') as String?;
  @override
  set tinhCode(String? value) => RealmObjectBase.set(this, 'tinhCode', value);

  @override
  String? get tinhName =>
      RealmObjectBase.get<String>(this, 'tinhName') as String?;
  @override
  set tinhName(String? value) => RealmObjectBase.set(this, 'tinhName', value);

  @override
  String? get xaCode => RealmObjectBase.get<String>(this, 'xaCode') as String?;
  @override
  set xaCode(String? value) => RealmObjectBase.set(this, 'xaCode', value);

  @override
  String? get xaName => RealmObjectBase.get<String>(this, 'xaName') as String?;
  @override
  set xaName(String? value) => RealmObjectBase.set(this, 'xaName', value);

  @override
  String? get thon => RealmObjectBase.get<String>(this, 'thon') as String?;
  @override
  set thon(String? value) => RealmObjectBase.set(this, 'thon', value);

  @override
  Stream<RealmObjectChanges<DiaChiModel>> get changes =>
      RealmObjectBase.getChanges<DiaChiModel>(this);

  @override
  Stream<RealmObjectChanges<DiaChiModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<DiaChiModel>(this, keyPaths);

  @override
  DiaChiModel freeze() => RealmObjectBase.freezeObject<DiaChiModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'loaiDiaChi': loaiDiaChi.toEJson(),
      'tinhCode': tinhCode.toEJson(),
      'tinhName': tinhName.toEJson(),
      'xaCode': xaCode.toEJson(),
      'xaName': xaName.toEJson(),
      'thon': thon.toEJson(),
    };
  }

  static EJsonValue _toEJson(DiaChiModel value) => value.toEJson();
  static DiaChiModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
      } =>
        DiaChiModel(
          fromEJson(id),
          loaiDiaChi: fromEJson(ejson['loaiDiaChi']),
          tinhCode: fromEJson(ejson['tinhCode']),
          tinhName: fromEJson(ejson['tinhName']),
          xaCode: fromEJson(ejson['xaCode']),
          xaName: fromEJson(ejson['xaName']),
          thon: fromEJson(ejson['thon']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(DiaChiModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, DiaChiModel, 'DiaChiModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('loaiDiaChi', RealmPropertyType.string, optional: true),
      SchemaProperty('tinhCode', RealmPropertyType.string, optional: true),
      SchemaProperty('tinhName', RealmPropertyType.string, optional: true),
      SchemaProperty('xaCode', RealmPropertyType.string, optional: true),
      SchemaProperty('xaName', RealmPropertyType.string, optional: true),
      SchemaProperty('thon', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
