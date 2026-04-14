// GENERATED CODE - DO NOT MODIFY BY HAND

part of '14_vo_chong_con_cai_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class VoChongConCaiModel extends $VoChongConCaiModel
    with RealmEntity, RealmObjectBase, RealmObject {
  VoChongConCaiModel(
    ObjectId id,
    bool daKetHon,
    bool daDangKyKetHon,
    bool coCon,
    bool daDangKyKhaiSinh, {
    String? lyDoCoCon,
    String? tenVoChong,
    String? diaChiVoChong,
    String? ngheNghiepVoChong,
    String? sdtVoChong,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'daKetHon', daKetHon);
    RealmObjectBase.set(this, 'daDangKyKetHon', daDangKyKetHon);
    RealmObjectBase.set(this, 'coCon', coCon);
    RealmObjectBase.set(this, 'lyDoCoCon', lyDoCoCon);
    RealmObjectBase.set(this, 'daDangKyKhaiSinh', daDangKyKhaiSinh);
    RealmObjectBase.set(this, 'tenVoChong', tenVoChong);
    RealmObjectBase.set(this, 'diaChiVoChong', diaChiVoChong);
    RealmObjectBase.set(this, 'ngheNghiepVoChong', ngheNghiepVoChong);
    RealmObjectBase.set(this, 'sdtVoChong', sdtVoChong);
  }

  VoChongConCaiModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  bool get daKetHon => RealmObjectBase.get<bool>(this, 'daKetHon') as bool;
  @override
  set daKetHon(bool value) => RealmObjectBase.set(this, 'daKetHon', value);

  @override
  bool get daDangKyKetHon =>
      RealmObjectBase.get<bool>(this, 'daDangKyKetHon') as bool;
  @override
  set daDangKyKetHon(bool value) =>
      RealmObjectBase.set(this, 'daDangKyKetHon', value);

  @override
  bool get coCon => RealmObjectBase.get<bool>(this, 'coCon') as bool;
  @override
  set coCon(bool value) => RealmObjectBase.set(this, 'coCon', value);

  @override
  String? get lyDoCoCon =>
      RealmObjectBase.get<String>(this, 'lyDoCoCon') as String?;
  @override
  set lyDoCoCon(String? value) => RealmObjectBase.set(this, 'lyDoCoCon', value);

  @override
  bool get daDangKyKhaiSinh =>
      RealmObjectBase.get<bool>(this, 'daDangKyKhaiSinh') as bool;
  @override
  set daDangKyKhaiSinh(bool value) =>
      RealmObjectBase.set(this, 'daDangKyKhaiSinh', value);

  @override
  String? get tenVoChong =>
      RealmObjectBase.get<String>(this, 'tenVoChong') as String?;
  @override
  set tenVoChong(String? value) =>
      RealmObjectBase.set(this, 'tenVoChong', value);

  @override
  String? get diaChiVoChong =>
      RealmObjectBase.get<String>(this, 'diaChiVoChong') as String?;
  @override
  set diaChiVoChong(String? value) =>
      RealmObjectBase.set(this, 'diaChiVoChong', value);

  @override
  String? get ngheNghiepVoChong =>
      RealmObjectBase.get<String>(this, 'ngheNghiepVoChong') as String?;
  @override
  set ngheNghiepVoChong(String? value) =>
      RealmObjectBase.set(this, 'ngheNghiepVoChong', value);

  @override
  String? get sdtVoChong =>
      RealmObjectBase.get<String>(this, 'sdtVoChong') as String?;
  @override
  set sdtVoChong(String? value) =>
      RealmObjectBase.set(this, 'sdtVoChong', value);

  @override
  Stream<RealmObjectChanges<VoChongConCaiModel>> get changes =>
      RealmObjectBase.getChanges<VoChongConCaiModel>(this);

  @override
  Stream<RealmObjectChanges<VoChongConCaiModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<VoChongConCaiModel>(this, keyPaths);

  @override
  VoChongConCaiModel freeze() =>
      RealmObjectBase.freezeObject<VoChongConCaiModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'daKetHon': daKetHon.toEJson(),
      'daDangKyKetHon': daDangKyKetHon.toEJson(),
      'coCon': coCon.toEJson(),
      'lyDoCoCon': lyDoCoCon.toEJson(),
      'daDangKyKhaiSinh': daDangKyKhaiSinh.toEJson(),
      'tenVoChong': tenVoChong.toEJson(),
      'diaChiVoChong': diaChiVoChong.toEJson(),
      'ngheNghiepVoChong': ngheNghiepVoChong.toEJson(),
      'sdtVoChong': sdtVoChong.toEJson(),
    };
  }

  static EJsonValue _toEJson(VoChongConCaiModel value) => value.toEJson();
  static VoChongConCaiModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'daKetHon': EJsonValue daKetHon,
        'daDangKyKetHon': EJsonValue daDangKyKetHon,
        'coCon': EJsonValue coCon,
        'daDangKyKhaiSinh': EJsonValue daDangKyKhaiSinh,
      } =>
        VoChongConCaiModel(
          fromEJson(id),
          fromEJson(daKetHon),
          fromEJson(daDangKyKetHon),
          fromEJson(coCon),
          fromEJson(daDangKyKhaiSinh),
          lyDoCoCon: fromEJson(ejson['lyDoCoCon']),
          tenVoChong: fromEJson(ejson['tenVoChong']),
          diaChiVoChong: fromEJson(ejson['diaChiVoChong']),
          ngheNghiepVoChong: fromEJson(ejson['ngheNghiepVoChong']),
          sdtVoChong: fromEJson(ejson['sdtVoChong']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(VoChongConCaiModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, VoChongConCaiModel, 'VoChongConCaiModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('daKetHon', RealmPropertyType.bool),
      SchemaProperty('daDangKyKetHon', RealmPropertyType.bool),
      SchemaProperty('coCon', RealmPropertyType.bool),
      SchemaProperty('lyDoCoCon', RealmPropertyType.string, optional: true),
      SchemaProperty('daDangKyKhaiSinh', RealmPropertyType.bool),
      SchemaProperty('tenVoChong', RealmPropertyType.string, optional: true),
      SchemaProperty('diaChiVoChong', RealmPropertyType.string, optional: true),
      SchemaProperty('ngheNghiepVoChong', RealmPropertyType.string,
          optional: true),
      SchemaProperty('sdtVoChong', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
