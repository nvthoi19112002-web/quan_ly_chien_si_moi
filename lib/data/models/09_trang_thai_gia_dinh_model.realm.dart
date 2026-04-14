// GENERATED CODE - DO NOT MODIFY BY HAND

part of '09_trang_thai_gia_dinh_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class TrangThaiGiaDinhModel extends $TrangThaiGiaDinhModel
    with RealmEntity, RealmObjectBase, RealmObject {
  TrangThaiGiaDinhModel(
    ObjectId id,
    String hoanCanhGiaDinh,
    String songVoiAi,
    bool laConNgoaiThu,
    bool boMeDangKyKetHon,
    bool laConNgoaiHon,
    bool boMeLyHon,
    int laConThuMay, {
    String? moTaKhoKhan,
    double? thuNhapGiaDinh,
    String? lyDoKhoKhan,
    String? lyDoLyHon,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'hoanCanhGiaDinh', hoanCanhGiaDinh);
    RealmObjectBase.set(this, 'moTaKhoKhan', moTaKhoKhan);
    RealmObjectBase.set(this, 'thuNhapGiaDinh', thuNhapGiaDinh);
    RealmObjectBase.set(this, 'lyDoKhoKhan', lyDoKhoKhan);
    RealmObjectBase.set(this, 'songVoiAi', songVoiAi);
    RealmObjectBase.set(this, 'laConNgoaiThu', laConNgoaiThu);
    RealmObjectBase.set(this, 'boMeDangKyKetHon', boMeDangKyKetHon);
    RealmObjectBase.set(this, 'laConNgoaiHon', laConNgoaiHon);
    RealmObjectBase.set(this, 'boMeLyHon', boMeLyHon);
    RealmObjectBase.set(this, 'lyDoLyHon', lyDoLyHon);
    RealmObjectBase.set(this, 'laConThuMay', laConThuMay);
  }

  TrangThaiGiaDinhModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get hoanCanhGiaDinh =>
      RealmObjectBase.get<String>(this, 'hoanCanhGiaDinh') as String;
  @override
  set hoanCanhGiaDinh(String value) =>
      RealmObjectBase.set(this, 'hoanCanhGiaDinh', value);

  @override
  String? get moTaKhoKhan =>
      RealmObjectBase.get<String>(this, 'moTaKhoKhan') as String?;
  @override
  set moTaKhoKhan(String? value) =>
      RealmObjectBase.set(this, 'moTaKhoKhan', value);

  @override
  double? get thuNhapGiaDinh =>
      RealmObjectBase.get<double>(this, 'thuNhapGiaDinh') as double?;
  @override
  set thuNhapGiaDinh(double? value) =>
      RealmObjectBase.set(this, 'thuNhapGiaDinh', value);

  @override
  String? get lyDoKhoKhan =>
      RealmObjectBase.get<String>(this, 'lyDoKhoKhan') as String?;
  @override
  set lyDoKhoKhan(String? value) =>
      RealmObjectBase.set(this, 'lyDoKhoKhan', value);

  @override
  String get songVoiAi =>
      RealmObjectBase.get<String>(this, 'songVoiAi') as String;
  @override
  set songVoiAi(String value) => RealmObjectBase.set(this, 'songVoiAi', value);

  @override
  bool get laConNgoaiThu =>
      RealmObjectBase.get<bool>(this, 'laConNgoaiThu') as bool;
  @override
  set laConNgoaiThu(bool value) =>
      RealmObjectBase.set(this, 'laConNgoaiThu', value);

  @override
  bool get boMeDangKyKetHon =>
      RealmObjectBase.get<bool>(this, 'boMeDangKyKetHon') as bool;
  @override
  set boMeDangKyKetHon(bool value) =>
      RealmObjectBase.set(this, 'boMeDangKyKetHon', value);

  @override
  bool get laConNgoaiHon =>
      RealmObjectBase.get<bool>(this, 'laConNgoaiHon') as bool;
  @override
  set laConNgoaiHon(bool value) =>
      RealmObjectBase.set(this, 'laConNgoaiHon', value);

  @override
  bool get boMeLyHon => RealmObjectBase.get<bool>(this, 'boMeLyHon') as bool;
  @override
  set boMeLyHon(bool value) => RealmObjectBase.set(this, 'boMeLyHon', value);

  @override
  String? get lyDoLyHon =>
      RealmObjectBase.get<String>(this, 'lyDoLyHon') as String?;
  @override
  set lyDoLyHon(String? value) => RealmObjectBase.set(this, 'lyDoLyHon', value);

  @override
  int get laConThuMay => RealmObjectBase.get<int>(this, 'laConThuMay') as int;
  @override
  set laConThuMay(int value) => RealmObjectBase.set(this, 'laConThuMay', value);

  @override
  Stream<RealmObjectChanges<TrangThaiGiaDinhModel>> get changes =>
      RealmObjectBase.getChanges<TrangThaiGiaDinhModel>(this);

  @override
  Stream<RealmObjectChanges<TrangThaiGiaDinhModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<TrangThaiGiaDinhModel>(this, keyPaths);

  @override
  TrangThaiGiaDinhModel freeze() =>
      RealmObjectBase.freezeObject<TrangThaiGiaDinhModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'hoanCanhGiaDinh': hoanCanhGiaDinh.toEJson(),
      'moTaKhoKhan': moTaKhoKhan.toEJson(),
      'thuNhapGiaDinh': thuNhapGiaDinh.toEJson(),
      'lyDoKhoKhan': lyDoKhoKhan.toEJson(),
      'songVoiAi': songVoiAi.toEJson(),
      'laConNgoaiThu': laConNgoaiThu.toEJson(),
      'boMeDangKyKetHon': boMeDangKyKetHon.toEJson(),
      'laConNgoaiHon': laConNgoaiHon.toEJson(),
      'boMeLyHon': boMeLyHon.toEJson(),
      'lyDoLyHon': lyDoLyHon.toEJson(),
      'laConThuMay': laConThuMay.toEJson(),
    };
  }

  static EJsonValue _toEJson(TrangThaiGiaDinhModel value) => value.toEJson();
  static TrangThaiGiaDinhModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'hoanCanhGiaDinh': EJsonValue hoanCanhGiaDinh,
        'songVoiAi': EJsonValue songVoiAi,
        'laConNgoaiThu': EJsonValue laConNgoaiThu,
        'boMeDangKyKetHon': EJsonValue boMeDangKyKetHon,
        'laConNgoaiHon': EJsonValue laConNgoaiHon,
        'boMeLyHon': EJsonValue boMeLyHon,
        'laConThuMay': EJsonValue laConThuMay,
      } =>
        TrangThaiGiaDinhModel(
          fromEJson(id),
          fromEJson(hoanCanhGiaDinh),
          fromEJson(songVoiAi),
          fromEJson(laConNgoaiThu),
          fromEJson(boMeDangKyKetHon),
          fromEJson(laConNgoaiHon),
          fromEJson(boMeLyHon),
          fromEJson(laConThuMay),
          moTaKhoKhan: fromEJson(ejson['moTaKhoKhan']),
          thuNhapGiaDinh: fromEJson(ejson['thuNhapGiaDinh']),
          lyDoKhoKhan: fromEJson(ejson['lyDoKhoKhan']),
          lyDoLyHon: fromEJson(ejson['lyDoLyHon']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(TrangThaiGiaDinhModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, TrangThaiGiaDinhModel,
        'TrangThaiGiaDinhModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('hoanCanhGiaDinh', RealmPropertyType.string),
      SchemaProperty('moTaKhoKhan', RealmPropertyType.string, optional: true),
      SchemaProperty('thuNhapGiaDinh', RealmPropertyType.double,
          optional: true),
      SchemaProperty('lyDoKhoKhan', RealmPropertyType.string, optional: true),
      SchemaProperty('songVoiAi', RealmPropertyType.string),
      SchemaProperty('laConNgoaiThu', RealmPropertyType.bool),
      SchemaProperty('boMeDangKyKetHon', RealmPropertyType.bool),
      SchemaProperty('laConNgoaiHon', RealmPropertyType.bool),
      SchemaProperty('boMeLyHon', RealmPropertyType.bool),
      SchemaProperty('lyDoLyHon', RealmPropertyType.string, optional: true),
      SchemaProperty('laConThuMay', RealmPropertyType.int),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
