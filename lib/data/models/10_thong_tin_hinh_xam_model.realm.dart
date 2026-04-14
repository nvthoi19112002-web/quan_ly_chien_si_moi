// GENERATED CODE - DO NOT MODIFY BY HAND

part of '10_thong_tin_hinh_xam_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinHinhXamModel extends $ThongTinHinhXamModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinHinhXamModel(
    ObjectId id,
    String noiDungXam,
    String kichThuoc,
    String viTri,
    String yNghia,
    String lyDoXam,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'noiDungXam', noiDungXam);
    RealmObjectBase.set(this, 'kichThuoc', kichThuoc);
    RealmObjectBase.set(this, 'viTri', viTri);
    RealmObjectBase.set(this, 'yNghia', yNghia);
    RealmObjectBase.set(this, 'lyDoXam', lyDoXam);
  }

  ThongTinHinhXamModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get noiDungXam =>
      RealmObjectBase.get<String>(this, 'noiDungXam') as String;
  @override
  set noiDungXam(String value) =>
      RealmObjectBase.set(this, 'noiDungXam', value);

  @override
  String get kichThuoc =>
      RealmObjectBase.get<String>(this, 'kichThuoc') as String;
  @override
  set kichThuoc(String value) => RealmObjectBase.set(this, 'kichThuoc', value);

  @override
  String get viTri => RealmObjectBase.get<String>(this, 'viTri') as String;
  @override
  set viTri(String value) => RealmObjectBase.set(this, 'viTri', value);

  @override
  String get yNghia => RealmObjectBase.get<String>(this, 'yNghia') as String;
  @override
  set yNghia(String value) => RealmObjectBase.set(this, 'yNghia', value);

  @override
  String get lyDoXam => RealmObjectBase.get<String>(this, 'lyDoXam') as String;
  @override
  set lyDoXam(String value) => RealmObjectBase.set(this, 'lyDoXam', value);

  @override
  Stream<RealmObjectChanges<ThongTinHinhXamModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinHinhXamModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinHinhXamModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinHinhXamModel>(this, keyPaths);

  @override
  ThongTinHinhXamModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinHinhXamModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'noiDungXam': noiDungXam.toEJson(),
      'kichThuoc': kichThuoc.toEJson(),
      'viTri': viTri.toEJson(),
      'yNghia': yNghia.toEJson(),
      'lyDoXam': lyDoXam.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinHinhXamModel value) => value.toEJson();
  static ThongTinHinhXamModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'noiDungXam': EJsonValue noiDungXam,
        'kichThuoc': EJsonValue kichThuoc,
        'viTri': EJsonValue viTri,
        'yNghia': EJsonValue yNghia,
        'lyDoXam': EJsonValue lyDoXam,
      } =>
        ThongTinHinhXamModel(
          fromEJson(id),
          fromEJson(noiDungXam),
          fromEJson(kichThuoc),
          fromEJson(viTri),
          fromEJson(yNghia),
          fromEJson(lyDoXam),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinHinhXamModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ThongTinHinhXamModel, 'ThongTinHinhXamModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('noiDungXam', RealmPropertyType.string),
      SchemaProperty('kichThuoc', RealmPropertyType.string),
      SchemaProperty('viTri', RealmPropertyType.string),
      SchemaProperty('yNghia', RealmPropertyType.string),
      SchemaProperty('lyDoXam', RealmPropertyType.string),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
