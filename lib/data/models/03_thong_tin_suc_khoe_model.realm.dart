// GENERATED CODE - DO NOT MODIFY BY HAND

part of '03_thong_tin_suc_khoe_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinSucKhoeModel extends $ThongTinSucKhoeModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinSucKhoeModel(
    ObjectId id,
    int loaiSucKhoe,
    double chieuCao,
    double canNang,
    String benhDangMac,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'loaiSucKhoe', loaiSucKhoe);
    RealmObjectBase.set(this, 'chieuCao', chieuCao);
    RealmObjectBase.set(this, 'canNang', canNang);
    RealmObjectBase.set(this, 'benhDangMac', benhDangMac);
  }

  ThongTinSucKhoeModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  int get loaiSucKhoe => RealmObjectBase.get<int>(this, 'loaiSucKhoe') as int;
  @override
  set loaiSucKhoe(int value) => RealmObjectBase.set(this, 'loaiSucKhoe', value);

  @override
  double get chieuCao =>
      RealmObjectBase.get<double>(this, 'chieuCao') as double;
  @override
  set chieuCao(double value) => RealmObjectBase.set(this, 'chieuCao', value);

  @override
  double get canNang => RealmObjectBase.get<double>(this, 'canNang') as double;
  @override
  set canNang(double value) => RealmObjectBase.set(this, 'canNang', value);

  @override
  String get benhDangMac =>
      RealmObjectBase.get<String>(this, 'benhDangMac') as String;
  @override
  set benhDangMac(String value) =>
      RealmObjectBase.set(this, 'benhDangMac', value);

  @override
  Stream<RealmObjectChanges<ThongTinSucKhoeModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinSucKhoeModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinSucKhoeModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinSucKhoeModel>(this, keyPaths);

  @override
  ThongTinSucKhoeModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinSucKhoeModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'loaiSucKhoe': loaiSucKhoe.toEJson(),
      'chieuCao': chieuCao.toEJson(),
      'canNang': canNang.toEJson(),
      'benhDangMac': benhDangMac.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinSucKhoeModel value) => value.toEJson();
  static ThongTinSucKhoeModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'loaiSucKhoe': EJsonValue loaiSucKhoe,
        'chieuCao': EJsonValue chieuCao,
        'canNang': EJsonValue canNang,
        'benhDangMac': EJsonValue benhDangMac,
      } =>
        ThongTinSucKhoeModel(
          fromEJson(id),
          fromEJson(loaiSucKhoe),
          fromEJson(chieuCao),
          fromEJson(canNang),
          fromEJson(benhDangMac),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinSucKhoeModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ThongTinSucKhoeModel, 'ThongTinSucKhoeModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('loaiSucKhoe', RealmPropertyType.int),
      SchemaProperty('chieuCao', RealmPropertyType.double),
      SchemaProperty('canNang', RealmPropertyType.double),
      SchemaProperty('benhDangMac', RealmPropertyType.string),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
