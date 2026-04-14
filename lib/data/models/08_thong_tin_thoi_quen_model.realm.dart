// GENERATED CODE - DO NOT MODIFY BY HAND

part of '08_thong_tin_thoi_quen_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ThongTinThoiQuenModel extends $ThongTinThoiQuenModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinThoiQuenModel(
    ObjectId id,
    bool nghienRuou,
    bool nghienThuoc,
    bool nghienGame,
    bool coNhuomToc,
    bool coNoNan, {
    String? moTaRuou,
    String? moTaThuoc,
    String? moTaGame,
    String? moTaNhuomToc,
    String? moTaNoNan,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'nghienRuou', nghienRuou);
    RealmObjectBase.set(this, 'moTaRuou', moTaRuou);
    RealmObjectBase.set(this, 'nghienThuoc', nghienThuoc);
    RealmObjectBase.set(this, 'moTaThuoc', moTaThuoc);
    RealmObjectBase.set(this, 'nghienGame', nghienGame);
    RealmObjectBase.set(this, 'moTaGame', moTaGame);
    RealmObjectBase.set(this, 'coNhuomToc', coNhuomToc);
    RealmObjectBase.set(this, 'moTaNhuomToc', moTaNhuomToc);
    RealmObjectBase.set(this, 'coNoNan', coNoNan);
    RealmObjectBase.set(this, 'moTaNoNan', moTaNoNan);
  }

  ThongTinThoiQuenModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  bool get nghienRuou => RealmObjectBase.get<bool>(this, 'nghienRuou') as bool;
  @override
  set nghienRuou(bool value) => RealmObjectBase.set(this, 'nghienRuou', value);

  @override
  String? get moTaRuou =>
      RealmObjectBase.get<String>(this, 'moTaRuou') as String?;
  @override
  set moTaRuou(String? value) => RealmObjectBase.set(this, 'moTaRuou', value);

  @override
  bool get nghienThuoc =>
      RealmObjectBase.get<bool>(this, 'nghienThuoc') as bool;
  @override
  set nghienThuoc(bool value) =>
      RealmObjectBase.set(this, 'nghienThuoc', value);

  @override
  String? get moTaThuoc =>
      RealmObjectBase.get<String>(this, 'moTaThuoc') as String?;
  @override
  set moTaThuoc(String? value) => RealmObjectBase.set(this, 'moTaThuoc', value);

  @override
  bool get nghienGame => RealmObjectBase.get<bool>(this, 'nghienGame') as bool;
  @override
  set nghienGame(bool value) => RealmObjectBase.set(this, 'nghienGame', value);

  @override
  String? get moTaGame =>
      RealmObjectBase.get<String>(this, 'moTaGame') as String?;
  @override
  set moTaGame(String? value) => RealmObjectBase.set(this, 'moTaGame', value);

  @override
  bool get coNhuomToc => RealmObjectBase.get<bool>(this, 'coNhuomToc') as bool;
  @override
  set coNhuomToc(bool value) => RealmObjectBase.set(this, 'coNhuomToc', value);

  @override
  String? get moTaNhuomToc =>
      RealmObjectBase.get<String>(this, 'moTaNhuomToc') as String?;
  @override
  set moTaNhuomToc(String? value) =>
      RealmObjectBase.set(this, 'moTaNhuomToc', value);

  @override
  bool get coNoNan => RealmObjectBase.get<bool>(this, 'coNoNan') as bool;
  @override
  set coNoNan(bool value) => RealmObjectBase.set(this, 'coNoNan', value);

  @override
  String? get moTaNoNan =>
      RealmObjectBase.get<String>(this, 'moTaNoNan') as String?;
  @override
  set moTaNoNan(String? value) => RealmObjectBase.set(this, 'moTaNoNan', value);

  @override
  Stream<RealmObjectChanges<ThongTinThoiQuenModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinThoiQuenModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinThoiQuenModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinThoiQuenModel>(this, keyPaths);

  @override
  ThongTinThoiQuenModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinThoiQuenModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'nghienRuou': nghienRuou.toEJson(),
      'moTaRuou': moTaRuou.toEJson(),
      'nghienThuoc': nghienThuoc.toEJson(),
      'moTaThuoc': moTaThuoc.toEJson(),
      'nghienGame': nghienGame.toEJson(),
      'moTaGame': moTaGame.toEJson(),
      'coNhuomToc': coNhuomToc.toEJson(),
      'moTaNhuomToc': moTaNhuomToc.toEJson(),
      'coNoNan': coNoNan.toEJson(),
      'moTaNoNan': moTaNoNan.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinThoiQuenModel value) => value.toEJson();
  static ThongTinThoiQuenModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'nghienRuou': EJsonValue nghienRuou,
        'nghienThuoc': EJsonValue nghienThuoc,
        'nghienGame': EJsonValue nghienGame,
        'coNhuomToc': EJsonValue coNhuomToc,
        'coNoNan': EJsonValue coNoNan,
      } =>
        ThongTinThoiQuenModel(
          fromEJson(id),
          fromEJson(nghienRuou),
          fromEJson(nghienThuoc),
          fromEJson(nghienGame),
          fromEJson(coNhuomToc),
          fromEJson(coNoNan),
          moTaRuou: fromEJson(ejson['moTaRuou']),
          moTaThuoc: fromEJson(ejson['moTaThuoc']),
          moTaGame: fromEJson(ejson['moTaGame']),
          moTaNhuomToc: fromEJson(ejson['moTaNhuomToc']),
          moTaNoNan: fromEJson(ejson['moTaNoNan']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinThoiQuenModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, ThongTinThoiQuenModel,
        'ThongTinThoiQuenModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('nghienRuou', RealmPropertyType.bool),
      SchemaProperty('moTaRuou', RealmPropertyType.string, optional: true),
      SchemaProperty('nghienThuoc', RealmPropertyType.bool),
      SchemaProperty('moTaThuoc', RealmPropertyType.string, optional: true),
      SchemaProperty('nghienGame', RealmPropertyType.bool),
      SchemaProperty('moTaGame', RealmPropertyType.string, optional: true),
      SchemaProperty('coNhuomToc', RealmPropertyType.bool),
      SchemaProperty('moTaNhuomToc', RealmPropertyType.string, optional: true),
      SchemaProperty('coNoNan', RealmPropertyType.bool),
      SchemaProperty('moTaNoNan', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
