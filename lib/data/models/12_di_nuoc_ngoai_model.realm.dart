// GENERATED CODE - DO NOT MODIFY BY HAND

part of '12_di_nuoc_ngoai_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class DiNuocNgoaiModel extends $DiNuocNgoaiModel
    with RealmEntity, RealmObjectBase, RealmObject {
  DiNuocNgoaiModel(
    ObjectId id,
    String hoTen,
    String quanHe,
    String dienDi,
    String quocGia,
    String thoiGianDi, {
    String? ghiChu,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hoTen', hoTen);
    RealmObjectBase.set(this, 'quanHe', quanHe);
    RealmObjectBase.set(this, 'dienDi', dienDi);
    RealmObjectBase.set(this, 'quocGia', quocGia);
    RealmObjectBase.set(this, 'thoiGianDi', thoiGianDi);
    RealmObjectBase.set(this, 'ghiChu', ghiChu);
  }

  DiNuocNgoaiModel._();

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
  String get dienDi => RealmObjectBase.get<String>(this, 'dienDi') as String;
  @override
  set dienDi(String value) => RealmObjectBase.set(this, 'dienDi', value);

  @override
  String get quocGia => RealmObjectBase.get<String>(this, 'quocGia') as String;
  @override
  set quocGia(String value) => RealmObjectBase.set(this, 'quocGia', value);

  @override
  String get thoiGianDi =>
      RealmObjectBase.get<String>(this, 'thoiGianDi') as String;
  @override
  set thoiGianDi(String value) =>
      RealmObjectBase.set(this, 'thoiGianDi', value);

  @override
  String? get ghiChu => RealmObjectBase.get<String>(this, 'ghiChu') as String?;
  @override
  set ghiChu(String? value) => RealmObjectBase.set(this, 'ghiChu', value);

  @override
  Stream<RealmObjectChanges<DiNuocNgoaiModel>> get changes =>
      RealmObjectBase.getChanges<DiNuocNgoaiModel>(this);

  @override
  Stream<RealmObjectChanges<DiNuocNgoaiModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<DiNuocNgoaiModel>(this, keyPaths);

  @override
  DiNuocNgoaiModel freeze() =>
      RealmObjectBase.freezeObject<DiNuocNgoaiModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'hoTen': hoTen.toEJson(),
      'quanHe': quanHe.toEJson(),
      'dienDi': dienDi.toEJson(),
      'quocGia': quocGia.toEJson(),
      'thoiGianDi': thoiGianDi.toEJson(),
      'ghiChu': ghiChu.toEJson(),
    };
  }

  static EJsonValue _toEJson(DiNuocNgoaiModel value) => value.toEJson();
  static DiNuocNgoaiModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'hoTen': EJsonValue hoTen,
        'quanHe': EJsonValue quanHe,
        'dienDi': EJsonValue dienDi,
        'quocGia': EJsonValue quocGia,
        'thoiGianDi': EJsonValue thoiGianDi,
      } =>
        DiNuocNgoaiModel(
          fromEJson(id),
          fromEJson(hoTen),
          fromEJson(quanHe),
          fromEJson(dienDi),
          fromEJson(quocGia),
          fromEJson(thoiGianDi),
          ghiChu: fromEJson(ejson['ghiChu']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(DiNuocNgoaiModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, DiNuocNgoaiModel, 'DiNuocNgoaiModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hoTen', RealmPropertyType.string),
      SchemaProperty('quanHe', RealmPropertyType.string),
      SchemaProperty('dienDi', RealmPropertyType.string),
      SchemaProperty('quocGia', RealmPropertyType.string),
      SchemaProperty('thoiGianDi', RealmPropertyType.string),
      SchemaProperty('ghiChu', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
