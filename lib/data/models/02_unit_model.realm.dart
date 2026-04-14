// GENERATED CODE - DO NOT MODIFY BY HAND

part of '02_unit_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class UnitModel extends $UnitModel
    with RealmEntity, RealmObjectBase, RealmObject {
  UnitModel(
    ObjectId id,
    String tenDonVi,
    String maDonVi, {
    UnitModel? parentUnit,
    Iterable<UnitModel> childUnits = const [],
    Iterable<CanBoModel> canBoList = const [],
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'tenDonVi', tenDonVi);
    RealmObjectBase.set(this, 'maDonVi', maDonVi);
    RealmObjectBase.set(this, 'parentUnit', parentUnit);
    RealmObjectBase.set<RealmList<UnitModel>>(
        this, 'childUnits', RealmList<UnitModel>(childUnits));
    RealmObjectBase.set<RealmList<CanBoModel>>(
        this, 'canBoList', RealmList<CanBoModel>(canBoList));
  }

  UnitModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get tenDonVi =>
      RealmObjectBase.get<String>(this, 'tenDonVi') as String;
  @override
  set tenDonVi(String value) => RealmObjectBase.set(this, 'tenDonVi', value);

  @override
  String get maDonVi => RealmObjectBase.get<String>(this, 'maDonVi') as String;
  @override
  set maDonVi(String value) => RealmObjectBase.set(this, 'maDonVi', value);

  @override
  UnitModel? get parentUnit =>
      RealmObjectBase.get<UnitModel>(this, 'parentUnit') as UnitModel?;
  @override
  set parentUnit(covariant UnitModel? value) =>
      RealmObjectBase.set(this, 'parentUnit', value);

  @override
  RealmList<UnitModel> get childUnits =>
      RealmObjectBase.get<UnitModel>(this, 'childUnits')
          as RealmList<UnitModel>;
  @override
  set childUnits(covariant RealmList<UnitModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<CanBoModel> get canBoList =>
      RealmObjectBase.get<CanBoModel>(this, 'canBoList')
          as RealmList<CanBoModel>;
  @override
  set canBoList(covariant RealmList<CanBoModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  Stream<RealmObjectChanges<UnitModel>> get changes =>
      RealmObjectBase.getChanges<UnitModel>(this);

  @override
  Stream<RealmObjectChanges<UnitModel>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<UnitModel>(this, keyPaths);

  @override
  UnitModel freeze() => RealmObjectBase.freezeObject<UnitModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'tenDonVi': tenDonVi.toEJson(),
      'maDonVi': maDonVi.toEJson(),
      'parentUnit': parentUnit.toEJson(),
      'childUnits': childUnits.toEJson(),
      'canBoList': canBoList.toEJson(),
    };
  }

  static EJsonValue _toEJson(UnitModel value) => value.toEJson();
  static UnitModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'tenDonVi': EJsonValue tenDonVi,
        'maDonVi': EJsonValue maDonVi,
      } =>
        UnitModel(
          fromEJson(id),
          fromEJson(tenDonVi),
          fromEJson(maDonVi),
          parentUnit: fromEJson(ejson['parentUnit']),
          childUnits: fromEJson(ejson['childUnits']),
          canBoList: fromEJson(ejson['canBoList']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(UnitModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, UnitModel, 'UnitModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('tenDonVi', RealmPropertyType.string),
      SchemaProperty('maDonVi', RealmPropertyType.string),
      SchemaProperty('parentUnit', RealmPropertyType.object,
          optional: true, linkTarget: 'UnitModel'),
      SchemaProperty('childUnits', RealmPropertyType.object,
          linkTarget: 'UnitModel', collectionType: RealmCollectionType.list),
      SchemaProperty('canBoList', RealmPropertyType.object,
          linkTarget: 'CanBoModel', collectionType: RealmCollectionType.list),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
