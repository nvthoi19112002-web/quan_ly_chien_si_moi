// GENERATED CODE - DO NOT MODIFY BY HAND

part of '05_vi_pham_phap_luat_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class ViPhamPhapLuatModel extends $ViPhamPhapLuatModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ViPhamPhapLuatModel(
    ObjectId id,
    String tenNguoiViPham,
    String quanHe,
    String thoiGianViPham,
    String noiDungViPham,
    String hinhThucXuLy,
    String mucDoXuLy,
    String loaiViPham,
    String lyDoViPham,
    String hauQua,
    String ghiChuThem,
  ) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'tenNguoiViPham', tenNguoiViPham);
    RealmObjectBase.set(this, 'quanHe', quanHe);
    RealmObjectBase.set(this, 'thoiGianViPham', thoiGianViPham);
    RealmObjectBase.set(this, 'noiDungViPham', noiDungViPham);
    RealmObjectBase.set(this, 'hinhThucXuLy', hinhThucXuLy);
    RealmObjectBase.set(this, 'mucDoXuLy', mucDoXuLy);
    RealmObjectBase.set(this, 'loaiViPham', loaiViPham);
    RealmObjectBase.set(this, 'lyDoViPham', lyDoViPham);
    RealmObjectBase.set(this, 'hauQua', hauQua);
    RealmObjectBase.set(this, 'ghiChuThem', ghiChuThem);
  }

  ViPhamPhapLuatModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get tenNguoiViPham =>
      RealmObjectBase.get<String>(this, 'tenNguoiViPham') as String;
  @override
  set tenNguoiViPham(String value) =>
      RealmObjectBase.set(this, 'tenNguoiViPham', value);

  @override
  String get quanHe => RealmObjectBase.get<String>(this, 'quanHe') as String;
  @override
  set quanHe(String value) => RealmObjectBase.set(this, 'quanHe', value);

  @override
  String get thoiGianViPham =>
      RealmObjectBase.get<String>(this, 'thoiGianViPham') as String;
  @override
  set thoiGianViPham(String value) =>
      RealmObjectBase.set(this, 'thoiGianViPham', value);

  @override
  String get noiDungViPham =>
      RealmObjectBase.get<String>(this, 'noiDungViPham') as String;
  @override
  set noiDungViPham(String value) =>
      RealmObjectBase.set(this, 'noiDungViPham', value);

  @override
  String get hinhThucXuLy =>
      RealmObjectBase.get<String>(this, 'hinhThucXuLy') as String;
  @override
  set hinhThucXuLy(String value) =>
      RealmObjectBase.set(this, 'hinhThucXuLy', value);

  @override
  String get mucDoXuLy =>
      RealmObjectBase.get<String>(this, 'mucDoXuLy') as String;
  @override
  set mucDoXuLy(String value) => RealmObjectBase.set(this, 'mucDoXuLy', value);

  @override
  String get loaiViPham =>
      RealmObjectBase.get<String>(this, 'loaiViPham') as String;
  @override
  set loaiViPham(String value) =>
      RealmObjectBase.set(this, 'loaiViPham', value);

  @override
  String get lyDoViPham =>
      RealmObjectBase.get<String>(this, 'lyDoViPham') as String;
  @override
  set lyDoViPham(String value) =>
      RealmObjectBase.set(this, 'lyDoViPham', value);

  @override
  String get hauQua => RealmObjectBase.get<String>(this, 'hauQua') as String;
  @override
  set hauQua(String value) => RealmObjectBase.set(this, 'hauQua', value);

  @override
  String get ghiChuThem =>
      RealmObjectBase.get<String>(this, 'ghiChuThem') as String;
  @override
  set ghiChuThem(String value) =>
      RealmObjectBase.set(this, 'ghiChuThem', value);

  @override
  Stream<RealmObjectChanges<ViPhamPhapLuatModel>> get changes =>
      RealmObjectBase.getChanges<ViPhamPhapLuatModel>(this);

  @override
  Stream<RealmObjectChanges<ViPhamPhapLuatModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ViPhamPhapLuatModel>(this, keyPaths);

  @override
  ViPhamPhapLuatModel freeze() =>
      RealmObjectBase.freezeObject<ViPhamPhapLuatModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'tenNguoiViPham': tenNguoiViPham.toEJson(),
      'quanHe': quanHe.toEJson(),
      'thoiGianViPham': thoiGianViPham.toEJson(),
      'noiDungViPham': noiDungViPham.toEJson(),
      'hinhThucXuLy': hinhThucXuLy.toEJson(),
      'mucDoXuLy': mucDoXuLy.toEJson(),
      'loaiViPham': loaiViPham.toEJson(),
      'lyDoViPham': lyDoViPham.toEJson(),
      'hauQua': hauQua.toEJson(),
      'ghiChuThem': ghiChuThem.toEJson(),
    };
  }

  static EJsonValue _toEJson(ViPhamPhapLuatModel value) => value.toEJson();
  static ViPhamPhapLuatModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'tenNguoiViPham': EJsonValue tenNguoiViPham,
        'quanHe': EJsonValue quanHe,
        'thoiGianViPham': EJsonValue thoiGianViPham,
        'noiDungViPham': EJsonValue noiDungViPham,
        'hinhThucXuLy': EJsonValue hinhThucXuLy,
        'mucDoXuLy': EJsonValue mucDoXuLy,
        'loaiViPham': EJsonValue loaiViPham,
        'lyDoViPham': EJsonValue lyDoViPham,
        'hauQua': EJsonValue hauQua,
        'ghiChuThem': EJsonValue ghiChuThem,
      } =>
        ViPhamPhapLuatModel(
          fromEJson(id),
          fromEJson(tenNguoiViPham),
          fromEJson(quanHe),
          fromEJson(thoiGianViPham),
          fromEJson(noiDungViPham),
          fromEJson(hinhThucXuLy),
          fromEJson(mucDoXuLy),
          fromEJson(loaiViPham),
          fromEJson(lyDoViPham),
          fromEJson(hauQua),
          fromEJson(ghiChuThem),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ViPhamPhapLuatModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ViPhamPhapLuatModel, 'ViPhamPhapLuatModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('tenNguoiViPham', RealmPropertyType.string),
      SchemaProperty('quanHe', RealmPropertyType.string),
      SchemaProperty('thoiGianViPham', RealmPropertyType.string),
      SchemaProperty('noiDungViPham', RealmPropertyType.string),
      SchemaProperty('hinhThucXuLy', RealmPropertyType.string),
      SchemaProperty('mucDoXuLy', RealmPropertyType.string),
      SchemaProperty('loaiViPham', RealmPropertyType.string),
      SchemaProperty('lyDoViPham', RealmPropertyType.string),
      SchemaProperty('hauQua', RealmPropertyType.string),
      SchemaProperty('ghiChuThem', RealmPropertyType.string),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
