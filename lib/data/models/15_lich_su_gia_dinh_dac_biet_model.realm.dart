// GENERATED CODE - DO NOT MODIFY BY HAND

part of '15_lich_su_gia_dinh_dac_biet_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class LichSuGiaDinhDacBietModel extends $LichSuGiaDinhDacBietModel
    with RealmEntity, RealmObjectBase, RealmObject {
  LichSuGiaDinhDacBietModel(
    ObjectId id,
    bool conNguyQuan,
    bool conThuongBenhBinh,
    bool conLietSi,
    bool chauMeVNAH,
    bool conCanBoDangVien,
    bool nguoiThanQuanDoi, {
    String? moTaNguyQuan,
    String? moTaThuongBenhBinh,
    String? moTaLietSi,
    String? moTaMeVNAH,
    String? thongTinCanBo,
    String? moTaNguoiThanQuanDoi,
    String? benhDiTruyenGiaDinh,
    String? benhNguoiThanDangMac,
    String? thoiGianBenhNguoiThan,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'conNguyQuan', conNguyQuan);
    RealmObjectBase.set(this, 'moTaNguyQuan', moTaNguyQuan);
    RealmObjectBase.set(this, 'conThuongBenhBinh', conThuongBenhBinh);
    RealmObjectBase.set(this, 'moTaThuongBenhBinh', moTaThuongBenhBinh);
    RealmObjectBase.set(this, 'conLietSi', conLietSi);
    RealmObjectBase.set(this, 'moTaLietSi', moTaLietSi);
    RealmObjectBase.set(this, 'chauMeVNAH', chauMeVNAH);
    RealmObjectBase.set(this, 'moTaMeVNAH', moTaMeVNAH);
    RealmObjectBase.set(this, 'conCanBoDangVien', conCanBoDangVien);
    RealmObjectBase.set(this, 'thongTinCanBo', thongTinCanBo);
    RealmObjectBase.set(this, 'nguoiThanQuanDoi', nguoiThanQuanDoi);
    RealmObjectBase.set(this, 'moTaNguoiThanQuanDoi', moTaNguoiThanQuanDoi);
    RealmObjectBase.set(this, 'benhDiTruyenGiaDinh', benhDiTruyenGiaDinh);
    RealmObjectBase.set(this, 'benhNguoiThanDangMac', benhNguoiThanDangMac);
    RealmObjectBase.set(this, 'thoiGianBenhNguoiThan', thoiGianBenhNguoiThan);
  }

  LichSuGiaDinhDacBietModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  bool get conNguyQuan =>
      RealmObjectBase.get<bool>(this, 'conNguyQuan') as bool;
  @override
  set conNguyQuan(bool value) =>
      RealmObjectBase.set(this, 'conNguyQuan', value);

  @override
  String? get moTaNguyQuan =>
      RealmObjectBase.get<String>(this, 'moTaNguyQuan') as String?;
  @override
  set moTaNguyQuan(String? value) =>
      RealmObjectBase.set(this, 'moTaNguyQuan', value);

  @override
  bool get conThuongBenhBinh =>
      RealmObjectBase.get<bool>(this, 'conThuongBenhBinh') as bool;
  @override
  set conThuongBenhBinh(bool value) =>
      RealmObjectBase.set(this, 'conThuongBenhBinh', value);

  @override
  String? get moTaThuongBenhBinh =>
      RealmObjectBase.get<String>(this, 'moTaThuongBenhBinh') as String?;
  @override
  set moTaThuongBenhBinh(String? value) =>
      RealmObjectBase.set(this, 'moTaThuongBenhBinh', value);

  @override
  bool get conLietSi => RealmObjectBase.get<bool>(this, 'conLietSi') as bool;
  @override
  set conLietSi(bool value) => RealmObjectBase.set(this, 'conLietSi', value);

  @override
  String? get moTaLietSi =>
      RealmObjectBase.get<String>(this, 'moTaLietSi') as String?;
  @override
  set moTaLietSi(String? value) =>
      RealmObjectBase.set(this, 'moTaLietSi', value);

  @override
  bool get chauMeVNAH => RealmObjectBase.get<bool>(this, 'chauMeVNAH') as bool;
  @override
  set chauMeVNAH(bool value) => RealmObjectBase.set(this, 'chauMeVNAH', value);

  @override
  String? get moTaMeVNAH =>
      RealmObjectBase.get<String>(this, 'moTaMeVNAH') as String?;
  @override
  set moTaMeVNAH(String? value) =>
      RealmObjectBase.set(this, 'moTaMeVNAH', value);

  @override
  bool get conCanBoDangVien =>
      RealmObjectBase.get<bool>(this, 'conCanBoDangVien') as bool;
  @override
  set conCanBoDangVien(bool value) =>
      RealmObjectBase.set(this, 'conCanBoDangVien', value);

  @override
  String? get thongTinCanBo =>
      RealmObjectBase.get<String>(this, 'thongTinCanBo') as String?;
  @override
  set thongTinCanBo(String? value) =>
      RealmObjectBase.set(this, 'thongTinCanBo', value);

  @override
  bool get nguoiThanQuanDoi =>
      RealmObjectBase.get<bool>(this, 'nguoiThanQuanDoi') as bool;
  @override
  set nguoiThanQuanDoi(bool value) =>
      RealmObjectBase.set(this, 'nguoiThanQuanDoi', value);

  @override
  String? get moTaNguoiThanQuanDoi =>
      RealmObjectBase.get<String>(this, 'moTaNguoiThanQuanDoi') as String?;
  @override
  set moTaNguoiThanQuanDoi(String? value) =>
      RealmObjectBase.set(this, 'moTaNguoiThanQuanDoi', value);

  @override
  String? get benhDiTruyenGiaDinh =>
      RealmObjectBase.get<String>(this, 'benhDiTruyenGiaDinh') as String?;
  @override
  set benhDiTruyenGiaDinh(String? value) =>
      RealmObjectBase.set(this, 'benhDiTruyenGiaDinh', value);

  @override
  String? get benhNguoiThanDangMac =>
      RealmObjectBase.get<String>(this, 'benhNguoiThanDangMac') as String?;
  @override
  set benhNguoiThanDangMac(String? value) =>
      RealmObjectBase.set(this, 'benhNguoiThanDangMac', value);

  @override
  String? get thoiGianBenhNguoiThan =>
      RealmObjectBase.get<String>(this, 'thoiGianBenhNguoiThan') as String?;
  @override
  set thoiGianBenhNguoiThan(String? value) =>
      RealmObjectBase.set(this, 'thoiGianBenhNguoiThan', value);

  @override
  Stream<RealmObjectChanges<LichSuGiaDinhDacBietModel>> get changes =>
      RealmObjectBase.getChanges<LichSuGiaDinhDacBietModel>(this);

  @override
  Stream<RealmObjectChanges<LichSuGiaDinhDacBietModel>> changesFor(
          [List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<LichSuGiaDinhDacBietModel>(this, keyPaths);

  @override
  LichSuGiaDinhDacBietModel freeze() =>
      RealmObjectBase.freezeObject<LichSuGiaDinhDacBietModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'conNguyQuan': conNguyQuan.toEJson(),
      'moTaNguyQuan': moTaNguyQuan.toEJson(),
      'conThuongBenhBinh': conThuongBenhBinh.toEJson(),
      'moTaThuongBenhBinh': moTaThuongBenhBinh.toEJson(),
      'conLietSi': conLietSi.toEJson(),
      'moTaLietSi': moTaLietSi.toEJson(),
      'chauMeVNAH': chauMeVNAH.toEJson(),
      'moTaMeVNAH': moTaMeVNAH.toEJson(),
      'conCanBoDangVien': conCanBoDangVien.toEJson(),
      'thongTinCanBo': thongTinCanBo.toEJson(),
      'nguoiThanQuanDoi': nguoiThanQuanDoi.toEJson(),
      'moTaNguoiThanQuanDoi': moTaNguoiThanQuanDoi.toEJson(),
      'benhDiTruyenGiaDinh': benhDiTruyenGiaDinh.toEJson(),
      'benhNguoiThanDangMac': benhNguoiThanDangMac.toEJson(),
      'thoiGianBenhNguoiThan': thoiGianBenhNguoiThan.toEJson(),
    };
  }

  static EJsonValue _toEJson(LichSuGiaDinhDacBietModel value) =>
      value.toEJson();
  static LichSuGiaDinhDacBietModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'conNguyQuan': EJsonValue conNguyQuan,
        'conThuongBenhBinh': EJsonValue conThuongBenhBinh,
        'conLietSi': EJsonValue conLietSi,
        'chauMeVNAH': EJsonValue chauMeVNAH,
        'conCanBoDangVien': EJsonValue conCanBoDangVien,
        'nguoiThanQuanDoi': EJsonValue nguoiThanQuanDoi,
      } =>
        LichSuGiaDinhDacBietModel(
          fromEJson(id),
          fromEJson(conNguyQuan),
          fromEJson(conThuongBenhBinh),
          fromEJson(conLietSi),
          fromEJson(chauMeVNAH),
          fromEJson(conCanBoDangVien),
          fromEJson(nguoiThanQuanDoi),
          moTaNguyQuan: fromEJson(ejson['moTaNguyQuan']),
          moTaThuongBenhBinh: fromEJson(ejson['moTaThuongBenhBinh']),
          moTaLietSi: fromEJson(ejson['moTaLietSi']),
          moTaMeVNAH: fromEJson(ejson['moTaMeVNAH']),
          thongTinCanBo: fromEJson(ejson['thongTinCanBo']),
          moTaNguoiThanQuanDoi: fromEJson(ejson['moTaNguoiThanQuanDoi']),
          benhDiTruyenGiaDinh: fromEJson(ejson['benhDiTruyenGiaDinh']),
          benhNguoiThanDangMac: fromEJson(ejson['benhNguoiThanDangMac']),
          thoiGianBenhNguoiThan: fromEJson(ejson['thoiGianBenhNguoiThan']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(LichSuGiaDinhDacBietModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, LichSuGiaDinhDacBietModel,
        'LichSuGiaDinhDacBietModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('conNguyQuan', RealmPropertyType.bool),
      SchemaProperty('moTaNguyQuan', RealmPropertyType.string, optional: true),
      SchemaProperty('conThuongBenhBinh', RealmPropertyType.bool),
      SchemaProperty('moTaThuongBenhBinh', RealmPropertyType.string,
          optional: true),
      SchemaProperty('conLietSi', RealmPropertyType.bool),
      SchemaProperty('moTaLietSi', RealmPropertyType.string, optional: true),
      SchemaProperty('chauMeVNAH', RealmPropertyType.bool),
      SchemaProperty('moTaMeVNAH', RealmPropertyType.string, optional: true),
      SchemaProperty('conCanBoDangVien', RealmPropertyType.bool),
      SchemaProperty('thongTinCanBo', RealmPropertyType.string, optional: true),
      SchemaProperty('nguoiThanQuanDoi', RealmPropertyType.bool),
      SchemaProperty('moTaNguoiThanQuanDoi', RealmPropertyType.string,
          optional: true),
      SchemaProperty('benhDiTruyenGiaDinh', RealmPropertyType.string,
          optional: true),
      SchemaProperty('benhNguoiThanDangMac', RealmPropertyType.string,
          optional: true),
      SchemaProperty('thoiGianBenhNguoiThan', RealmPropertyType.string,
          optional: true),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
