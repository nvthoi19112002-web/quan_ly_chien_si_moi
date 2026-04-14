// GENERATED CODE - DO NOT MODIFY BY HAND

part of '17_thong_tin_bo_sung_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class NguoiYeuModel extends $NguoiYeuModel
    with RealmEntity, RealmObjectBase, RealmObject {
  NguoiYeuModel(
    ObjectId id, {
    String? hoTen,
    DateTime? ngaySinh,
    String? soDienThoai,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hoTen', hoTen);
    RealmObjectBase.set(this, 'ngaySinh', ngaySinh);
    RealmObjectBase.set(this, 'soDienThoai', soDienThoai);
  }

  NguoiYeuModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String? get hoTen => RealmObjectBase.get<String>(this, 'hoTen') as String?;
  @override
  set hoTen(String? value) => RealmObjectBase.set(this, 'hoTen', value);

  @override
  DateTime? get ngaySinh =>
      RealmObjectBase.get<DateTime>(this, 'ngaySinh') as DateTime?;
  @override
  set ngaySinh(DateTime? value) => RealmObjectBase.set(this, 'ngaySinh', value);

  @override
  String? get soDienThoai =>
      RealmObjectBase.get<String>(this, 'soDienThoai') as String?;
  @override
  set soDienThoai(String? value) =>
      RealmObjectBase.set(this, 'soDienThoai', value);

  @override
  Stream<RealmObjectChanges<NguoiYeuModel>> get changes =>
      RealmObjectBase.getChanges<NguoiYeuModel>(this);

  @override
  Stream<RealmObjectChanges<NguoiYeuModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<NguoiYeuModel>(this, keyPaths);

  @override
  NguoiYeuModel freeze() => RealmObjectBase.freezeObject<NguoiYeuModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'hoTen': hoTen.toEJson(),
      'ngaySinh': ngaySinh.toEJson(),
      'soDienThoai': soDienThoai.toEJson(),
    };
  }

  static EJsonValue _toEJson(NguoiYeuModel value) => value.toEJson();
  static NguoiYeuModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
      } =>
        NguoiYeuModel(
          fromEJson(id),
          hoTen: fromEJson(ejson['hoTen']),
          ngaySinh: fromEJson(ejson['ngaySinh']),
          soDienThoai: fromEJson(ejson['soDienThoai']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(NguoiYeuModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, NguoiYeuModel, 'NguoiYeuModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hoTen', RealmPropertyType.string, optional: true),
      SchemaProperty('ngaySinh', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('soDienThoai', RealmPropertyType.string, optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}

class ThongTinBoSungModel extends $ThongTinBoSungModel
    with RealmEntity, RealmObjectBase, RealmObject {
  ThongTinBoSungModel(
    ObjectId id, {
    bool? phucVuLauDai,
    String? moTaNguyenVongLauDai,
    bool? coNguoiYeu,
    NguoiYeuModel? nguoiYeu,
    bool? thamGiaBangNhomToiPham,
    bool? laQuanNhanTaoNguonDiaPhuong,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'phucVuLauDai', phucVuLauDai);
    RealmObjectBase.set(this, 'moTaNguyenVongLauDai', moTaNguyenVongLauDai);
    RealmObjectBase.set(this, 'coNguoiYeu', coNguoiYeu);
    RealmObjectBase.set(this, 'nguoiYeu', nguoiYeu);
    RealmObjectBase.set(this, 'thamGiaBangNhomToiPham', thamGiaBangNhomToiPham);
    RealmObjectBase.set(
        this, 'laQuanNhanTaoNguonDiaPhuong', laQuanNhanTaoNguonDiaPhuong);
  }

  ThongTinBoSungModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  bool? get phucVuLauDai =>
      RealmObjectBase.get<bool>(this, 'phucVuLauDai') as bool?;
  @override
  set phucVuLauDai(bool? value) =>
      RealmObjectBase.set(this, 'phucVuLauDai', value);

  @override
  String? get moTaNguyenVongLauDai =>
      RealmObjectBase.get<String>(this, 'moTaNguyenVongLauDai') as String?;
  @override
  set moTaNguyenVongLauDai(String? value) =>
      RealmObjectBase.set(this, 'moTaNguyenVongLauDai', value);

  @override
  bool? get coNguoiYeu =>
      RealmObjectBase.get<bool>(this, 'coNguoiYeu') as bool?;
  @override
  set coNguoiYeu(bool? value) => RealmObjectBase.set(this, 'coNguoiYeu', value);

  @override
  NguoiYeuModel? get nguoiYeu =>
      RealmObjectBase.get<NguoiYeuModel>(this, 'nguoiYeu') as NguoiYeuModel?;
  @override
  set nguoiYeu(covariant NguoiYeuModel? value) =>
      RealmObjectBase.set(this, 'nguoiYeu', value);

  @override
  bool? get thamGiaBangNhomToiPham =>
      RealmObjectBase.get<bool>(this, 'thamGiaBangNhomToiPham') as bool?;
  @override
  set thamGiaBangNhomToiPham(bool? value) =>
      RealmObjectBase.set(this, 'thamGiaBangNhomToiPham', value);

  @override
  bool? get laQuanNhanTaoNguonDiaPhuong =>
      RealmObjectBase.get<bool>(this, 'laQuanNhanTaoNguonDiaPhuong') as bool?;
  @override
  set laQuanNhanTaoNguonDiaPhuong(bool? value) =>
      RealmObjectBase.set(this, 'laQuanNhanTaoNguonDiaPhuong', value);

  @override
  Stream<RealmObjectChanges<ThongTinBoSungModel>> get changes =>
      RealmObjectBase.getChanges<ThongTinBoSungModel>(this);

  @override
  Stream<RealmObjectChanges<ThongTinBoSungModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<ThongTinBoSungModel>(this, keyPaths);

  @override
  ThongTinBoSungModel freeze() =>
      RealmObjectBase.freezeObject<ThongTinBoSungModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'phucVuLauDai': phucVuLauDai.toEJson(),
      'moTaNguyenVongLauDai': moTaNguyenVongLauDai.toEJson(),
      'coNguoiYeu': coNguoiYeu.toEJson(),
      'nguoiYeu': nguoiYeu.toEJson(),
      'thamGiaBangNhomToiPham': thamGiaBangNhomToiPham.toEJson(),
      'laQuanNhanTaoNguonDiaPhuong': laQuanNhanTaoNguonDiaPhuong.toEJson(),
    };
  }

  static EJsonValue _toEJson(ThongTinBoSungModel value) => value.toEJson();
  static ThongTinBoSungModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
      } =>
        ThongTinBoSungModel(
          fromEJson(id),
          phucVuLauDai: fromEJson(ejson['phucVuLauDai']),
          moTaNguyenVongLauDai: fromEJson(ejson['moTaNguyenVongLauDai']),
          coNguoiYeu: fromEJson(ejson['coNguoiYeu']),
          nguoiYeu: fromEJson(ejson['nguoiYeu']),
          thamGiaBangNhomToiPham: fromEJson(ejson['thamGiaBangNhomToiPham']),
          laQuanNhanTaoNguonDiaPhuong:
              fromEJson(ejson['laQuanNhanTaoNguonDiaPhuong']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(ThongTinBoSungModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, ThongTinBoSungModel, 'ThongTinBoSungModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('phucVuLauDai', RealmPropertyType.bool, optional: true),
      SchemaProperty('moTaNguyenVongLauDai', RealmPropertyType.string,
          optional: true),
      SchemaProperty('coNguoiYeu', RealmPropertyType.bool, optional: true),
      SchemaProperty('nguoiYeu', RealmPropertyType.object,
          optional: true, linkTarget: 'NguoiYeuModel'),
      SchemaProperty('thamGiaBangNhomToiPham', RealmPropertyType.bool,
          optional: true),
      SchemaProperty('laQuanNhanTaoNguonDiaPhuong', RealmPropertyType.bool,
          optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
