// GENERATED CODE - DO NOT MODIFY BY HAND

part of '16_thong_tin_cccd_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinCCCDModel extends $ThongTinCCCDModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinCCCDModel(
    ObjectId id, {
    String? soCCCD,
    DateTime? ngayCap,
    String? noiCap,
    DateTime? hanSuDung,
    Iterable<int> anhMatTruoc = const [],
    Iterable<int> anhMatSau = const [],
  }) {
    RealmObjectBase.set(this, '_id', id);
    RealmObjectBase.set(this, 'soCCCD', soCCCD);
    RealmObjectBase.set(this, 'ngayCap', ngayCap);
    RealmObjectBase.set(this, 'noiCap', noiCap);
    RealmObjectBase.set(this, 'hanSuDung', hanSuDung);
    RealmObjectBase.set<RealmList<int>>(
        this, 'anhMatTruoc', RealmList<int>(anhMatTruoc));
    RealmObjectBase.set<RealmList<int>>(
        this, 'anhMatSau', RealmList<int>(anhMatSau));
  }

  ThongTinCCCDModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, '_id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, '_id', value);

  @override
  String? get soCCCD => RealmObjectBase.get<String>(this, 'soCCCD') as String?;
  @override
  set soCCCD(String? value) => RealmObjectBase.set(this, 'soCCCD', value);

  @override
  DateTime? get ngayCap =>
      RealmObjectBase.get<DateTime>(this, 'ngayCap') as DateTime?;
  @override
  set ngayCap(DateTime? value) => RealmObjectBase.set(this, 'ngayCap', value);

  @override
  String? get noiCap => RealmObjectBase.get<String>(this, 'noiCap') as String?;
  @override
  set noiCap(String? value) => RealmObjectBase.set(this, 'noiCap', value);

  @override
  DateTime? get hanSuDung =>
      RealmObjectBase.get<DateTime>(this, 'hanSuDung') as DateTime?;
  @override
  set hanSuDung(DateTime? value) =>
      RealmObjectBase.set(this, 'hanSuDung', value);

  @override
  RealmList<int> get anhMatTruoc =>
      RealmObjectBase.get<int>(this, 'anhMatTruoc') as RealmList<int>;
  @override
  set anhMatTruoc(covariant RealmList<int> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<int> get anhMatSau =>
      RealmObjectBase.get<int>(this, 'anhMatSau') as RealmList<int>;
  @override
  set anhMatSau(covariant RealmList<int> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<ThongTinCCCDModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinCCCDModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinCCCDModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinCCCDModel>(this, keyPaths);

  @override
  ThongTinCCCDModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinCCCDModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      '_id': id.toEJson(),
      'soCCCD': soCCCD.toEJson(),
      'ngayCap': ngayCap.toEJson(),
      'noiCap': noiCap.toEJson(),
      'hanSuDung': hanSuDung.toEJson(),
      'anhMatTruoc': anhMatTruoc.toEJson(),
      'anhMatSau': anhMatSau.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinCCCDModel value) => value.toEJson();
  static ThongTinCCCDModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        '_id': EJsonValue id,
      } =>
        ThongTinCCCDModel(
          fromEJson(id),
          soCCCD: fromEJson(ejson['soCCCD']),
          ngayCap: fromEJson(ejson['ngayCap']),
          noiCap: fromEJson(ejson['noiCap']),
          hanSuDung: fromEJson(ejson['hanSuDung']),
          anhMatTruoc: fromEJson(ejson['anhMatTruoc']),
          anhMatSau: fromEJson(ejson['anhMatSau']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinCCCDModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ThongTinCCCDModel, 'ThongTinCCCDModel', [
      SchemaProperty('id', RealmPropertyType.objectid,
          mapTo: '_id', primaryKey: true),
      SchemaProperty('soCCCD', RealmPropertyType.string, optional: true),
      SchemaProperty('ngayCap', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('noiCap', RealmPropertyType.string, optional: true),
      SchemaProperty('hanSuDung', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('anhMatTruoc', RealmPropertyType.int,
          collectionType: RealmCollectionType.list),
      SchemaProperty('anhMatSau', RealmPropertyType.int,
          collectionType: RealmCollectionType.list),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
