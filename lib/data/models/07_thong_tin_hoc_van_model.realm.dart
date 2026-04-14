// GENERATED CODE - DO NOT MODIFY BY HAND

part of '07_thong_tin_hoc_van_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinHocVanModel extends $ThongTinHocVanModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinHocVanModel(
    ObjectId id,
    bool coBaoLuu, {
    String? tenTruong,
    String? chuyenNganh,
    String? thoiGianBaoLuu,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'tenTruong', tenTruong);
    RealmObjectBase.set(this, 'chuyenNganh', chuyenNganh);
    RealmObjectBase.set(this, 'coBaoLuu', coBaoLuu);
    RealmObjectBase.set(this, 'thoiGianBaoLuu', thoiGianBaoLuu);
  }

  ThongTinHocVanModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get tenTruong =>
      RealmObjectBase.get<String>(this, 'tenTruong') as String?;
  @override
  set tenTruong(String? value) => RealmObjectBase.set(this, 'tenTruong', value);

  @override
  String? get chuyenNganh =>
      RealmObjectBase.get<String>(this, 'chuyenNganh') as String?;
  @override
  set chuyenNganh(String? value) =>
      RealmObjectBase.set(this, 'chuyenNganh', value);

  @override
  bool get coBaoLuu => RealmObjectBase.get<bool>(this, 'coBaoLuu') as bool;
  @override
  set coBaoLuu(bool value) => RealmObjectBase.set(this, 'coBaoLuu', value);

  @override
  String? get thoiGianBaoLuu =>
      RealmObjectBase.get<String>(this, 'thoiGianBaoLuu') as String?;
  @override
  set thoiGianBaoLuu(String? value) =>
      RealmObjectBase.set(this, 'thoiGianBaoLuu', value);

  @override
  Stream<RealmObjectChanges<ThongTinHocVanModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinHocVanModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinHocVanModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinHocVanModel>(this, keyPaths);

  @override
  ThongTinHocVanModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinHocVanModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'tenTruong': tenTruong.toEJson(),
      'chuyenNganh': chuyenNganh.toEJson(),
      'coBaoLuu': coBaoLuu.toEJson(),
      'thoiGianBaoLuu': thoiGianBaoLuu.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinHocVanModel value) => value.toEJson();
  static ThongTinHocVanModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'coBaoLuu': EJsonValue coBaoLuu,
      } =>
        ThongTinHocVanModel(
          fromEJson(id),
          fromEJson(coBaoLuu),
          tenTruong: fromEJson(ejson['tenTruong']),
          chuyenNganh: fromEJson(ejson['chuyenNganh']),
          thoiGianBaoLuu: fromEJson(ejson['thoiGianBaoLuu']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinHocVanModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ThongTinHocVanModel, 'ThongTinHocVanModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('tenTruong', RealmPropertyType.string, optional: true),
      SchemaProperty('chuyenNganh', RealmPropertyType.string, optional: true),
      SchemaProperty('coBaoLuu', RealmPropertyType.bool),
      SchemaProperty('thoiGianBaoLuu', RealmPropertyType.string,
          optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
