// GENERATED CODE - DO NOT MODIFY BY HAND

part of '01_can_bo_model.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// ignore_for_file: type=lint
class CanBoModel extends $CanBoModel
    with RealmEntity, RealmObjectBase, RealmObject {
  CanBoModel(
    ObjectId id,
    String canBoCode,
    String hoTen,
    String gioiTinh,
    DateTime ngaySinh,
    String soDienThoai,
    String email, {
    Iterable<int> anhChanDung = const [],
    String? danToc,
    String? tonGiao,
    String? trinhDoVanHoa,
    bool? laDangVien,
    DateTime? ngayVaoDang,
    String? capUy,
    bool? laDoanVien,
    DateTime? ngayVaoDoan,
    String? capBac,
    String? chucVu,
    String? cnqs,
    DateTime? nhapngu,
    DateTime? xuatNgu,
    UnitModel? unit,
    ThongTinSucKhoeModel? sucKhoe,
    Iterable<DiaChiModel> diaChiList = const [],
    ThongTinHocVanModel? hocVan,
    ThongTinThoiQuenModel? thoiQuen,
    TrangThaiGiaDinhModel? trangThaiGiaDinh,
    Iterable<ThongTinHinhXamModel> hinhXam = const [],
    Iterable<MangXaHoiModel> mangXaHoi = const [],
    ThongTinCongViecModel? congViec,
    Iterable<ThanhVienGiaDinhModel> thanhVienGiaDinh = const [],
    Iterable<ViPhamPhapLuatModel> viPhamPhapLuat = const [],
    Iterable<DiNuocNgoaiModel> diNuocNgoai = const [],
    VoChongConCaiModel? voChongConCai,
    LichSuGiaDinhDacBietModel? lichSuGiaDinhDacBiet,
    ThongTinCCCDModel? cccd,
    ThongTinBoSungModel? thongTinBoSung,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'canBoCode', canBoCode);
    RealmObjectBase.set(this, 'hoTen', hoTen);
    RealmObjectBase.set(this, 'gioiTinh', gioiTinh);
    RealmObjectBase.set(this, 'ngaySinh', ngaySinh);
    RealmObjectBase.set(this, 'soDienThoai', soDienThoai);
    RealmObjectBase.set(this, 'email', email);
    RealmObjectBase.set<RealmList<int>>(
        this, 'anhChanDung', RealmList<int>(anhChanDung));
    RealmObjectBase.set(this, 'danToc', danToc);
    RealmObjectBase.set(this, 'tonGiao', tonGiao);
    RealmObjectBase.set(this, 'trinhDoVanHoa', trinhDoVanHoa);
    RealmObjectBase.set(this, 'laDangVien', laDangVien);
    RealmObjectBase.set(this, 'ngayVaoDang', ngayVaoDang);
    RealmObjectBase.set(this, 'capUy', capUy);
    RealmObjectBase.set(this, 'laDoanVien', laDoanVien);
    RealmObjectBase.set(this, 'ngayVaoDoan', ngayVaoDoan);
    RealmObjectBase.set(this, 'capBac', capBac);
    RealmObjectBase.set(this, 'chucVu', chucVu);
    RealmObjectBase.set(this, 'cnqs', cnqs);
    RealmObjectBase.set(this, 'nhapngu', nhapngu);
    RealmObjectBase.set(this, 'xuatNgu', xuatNgu);
    RealmObjectBase.set(this, 'unit', unit);
    RealmObjectBase.set(this, 'sucKhoe', sucKhoe);
    RealmObjectBase.set<RealmList<DiaChiModel>>(
        this, 'diaChiList', RealmList<DiaChiModel>(diaChiList));
    RealmObjectBase.set(this, 'hocVan', hocVan);
    RealmObjectBase.set(this, 'thoiQuen', thoiQuen);
    RealmObjectBase.set(this, 'trangThaiGiaDinh', trangThaiGiaDinh);
    RealmObjectBase.set<RealmList<ThongTinHinhXamModel>>(
        this, 'hinhXam', RealmList<ThongTinHinhXamModel>(hinhXam));
    RealmObjectBase.set<RealmList<MangXaHoiModel>>(
        this, 'mangXaHoi', RealmList<MangXaHoiModel>(mangXaHoi));
    RealmObjectBase.set(this, 'congViec', congViec);
    RealmObjectBase.set<RealmList<ThanhVienGiaDinhModel>>(this,
        'thanhVienGiaDinh', RealmList<ThanhVienGiaDinhModel>(thanhVienGiaDinh));
    RealmObjectBase.set<RealmList<ViPhamPhapLuatModel>>(
        this, 'viPhamPhapLuat', RealmList<ViPhamPhapLuatModel>(viPhamPhapLuat));
    RealmObjectBase.set<RealmList<DiNuocNgoaiModel>>(
        this, 'diNuocNgoai', RealmList<DiNuocNgoaiModel>(diNuocNgoai));
    RealmObjectBase.set(this, 'voChongConCai', voChongConCai);
    RealmObjectBase.set(this, 'lichSuGiaDinhDacBiet', lichSuGiaDinhDacBiet);
    RealmObjectBase.set(this, 'cccd', cccd);
    RealmObjectBase.set(this, 'thongTinBoSung', thongTinBoSung);
  }

  CanBoModel._();

  @override
  ObjectId get id => RealmObjectBase.get<ObjectId>(this, 'id') as ObjectId;
  @override
  set id(ObjectId value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get canBoCode =>
      RealmObjectBase.get<String>(this, 'canBoCode') as String;
  @override
  set canBoCode(String value) => RealmObjectBase.set(this, 'canBoCode', value);

  @override
  String get hoTen => RealmObjectBase.get<String>(this, 'hoTen') as String;
  @override
  set hoTen(String value) => RealmObjectBase.set(this, 'hoTen', value);

  @override
  String get gioiTinh =>
      RealmObjectBase.get<String>(this, 'gioiTinh') as String;
  @override
  set gioiTinh(String value) => RealmObjectBase.set(this, 'gioiTinh', value);

  @override
  DateTime get ngaySinh =>
      RealmObjectBase.get<DateTime>(this, 'ngaySinh') as DateTime;
  @override
  set ngaySinh(DateTime value) => RealmObjectBase.set(this, 'ngaySinh', value);

  @override
  String get soDienThoai =>
      RealmObjectBase.get<String>(this, 'soDienThoai') as String;
  @override
  set soDienThoai(String value) =>
      RealmObjectBase.set(this, 'soDienThoai', value);

  @override
  String get email => RealmObjectBase.get<String>(this, 'email') as String;
  @override
  set email(String value) => RealmObjectBase.set(this, 'email', value);

  @override
  RealmList<int> get anhChanDung =>
      RealmObjectBase.get<int>(this, 'anhChanDung') as RealmList<int>;
  @override
  set anhChanDung(covariant RealmList<int> value) =>
      throw RealmUnsupportedSetError();

  @override
  String? get danToc => RealmObjectBase.get<String>(this, 'danToc') as String?;
  @override
  set danToc(String? value) => RealmObjectBase.set(this, 'danToc', value);

  @override
  String? get tonGiao =>
      RealmObjectBase.get<String>(this, 'tonGiao') as String?;
  @override
  set tonGiao(String? value) => RealmObjectBase.set(this, 'tonGiao', value);

  @override
  String? get trinhDoVanHoa =>
      RealmObjectBase.get<String>(this, 'trinhDoVanHoa') as String?;
  @override
  set trinhDoVanHoa(String? value) =>
      RealmObjectBase.set(this, 'trinhDoVanHoa', value);

  @override
  bool? get laDangVien =>
      RealmObjectBase.get<bool>(this, 'laDangVien') as bool?;
  @override
  set laDangVien(bool? value) => RealmObjectBase.set(this, 'laDangVien', value);

  @override
  DateTime? get ngayVaoDang =>
      RealmObjectBase.get<DateTime>(this, 'ngayVaoDang') as DateTime?;
  @override
  set ngayVaoDang(DateTime? value) =>
      RealmObjectBase.set(this, 'ngayVaoDang', value);

  @override
  String? get capUy => RealmObjectBase.get<String>(this, 'capUy') as String?;
  @override
  set capUy(String? value) => RealmObjectBase.set(this, 'capUy', value);

  @override
  bool? get laDoanVien =>
      RealmObjectBase.get<bool>(this, 'laDoanVien') as bool?;
  @override
  set laDoanVien(bool? value) => RealmObjectBase.set(this, 'laDoanVien', value);

  @override
  DateTime? get ngayVaoDoan =>
      RealmObjectBase.get<DateTime>(this, 'ngayVaoDoan') as DateTime?;
  @override
  set ngayVaoDoan(DateTime? value) =>
      RealmObjectBase.set(this, 'ngayVaoDoan', value);

  @override
  String? get capBac => RealmObjectBase.get<String>(this, 'capBac') as String?;
  @override
  set capBac(String? value) => RealmObjectBase.set(this, 'capBac', value);

  @override
  String? get chucVu => RealmObjectBase.get<String>(this, 'chucVu') as String?;
  @override
  set chucVu(String? value) => RealmObjectBase.set(this, 'chucVu', value);

  @override
  String? get cnqs => RealmObjectBase.get<String>(this, 'cnqs') as String?;
  @override
  set cnqs(String? value) => RealmObjectBase.set(this, 'cnqs', value);

  @override
  DateTime? get nhapngu =>
      RealmObjectBase.get<DateTime>(this, 'nhapngu') as DateTime?;
  @override
  set nhapngu(DateTime? value) => RealmObjectBase.set(this, 'nhapngu', value);

  @override
  DateTime? get xuatNgu =>
      RealmObjectBase.get<DateTime>(this, 'xuatNgu') as DateTime?;
  @override
  set xuatNgu(DateTime? value) => RealmObjectBase.set(this, 'xuatNgu', value);

  @override
  UnitModel? get unit =>
      RealmObjectBase.get<UnitModel>(this, 'unit') as UnitModel?;
  @override
  set unit(covariant UnitModel? value) =>
      RealmObjectBase.set(this, 'unit', value);

  @override
  ThongTinSucKhoeModel? get sucKhoe =>
      RealmObjectBase.get<ThongTinSucKhoeModel>(this, 'sucKhoe')
          as ThongTinSucKhoeModel?;
  @override
  set sucKhoe(covariant ThongTinSucKhoeModel? value) =>
      RealmObjectBase.set(this, 'sucKhoe', value);

  @override
  RealmList<DiaChiModel> get diaChiList =>
      RealmObjectBase.get<DiaChiModel>(this, 'diaChiList')
          as RealmList<DiaChiModel>;
  @override
  set diaChiList(covariant RealmList<DiaChiModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  ThongTinHocVanModel? get hocVan =>
      RealmObjectBase.get<ThongTinHocVanModel>(this, 'hocVan')
          as ThongTinHocVanModel?;
  @override
  set hocVan(covariant ThongTinHocVanModel? value) =>
      RealmObjectBase.set(this, 'hocVan', value);

  @override
  ThongTinThoiQuenModel? get thoiQuen =>
      RealmObjectBase.get<ThongTinThoiQuenModel>(this, 'thoiQuen')
          as ThongTinThoiQuenModel?;
  @override
  set thoiQuen(covariant ThongTinThoiQuenModel? value) =>
      RealmObjectBase.set(this, 'thoiQuen', value);

  @override
  TrangThaiGiaDinhModel? get trangThaiGiaDinh =>
      RealmObjectBase.get<TrangThaiGiaDinhModel>(this, 'trangThaiGiaDinh')
          as TrangThaiGiaDinhModel?;
  @override
  set trangThaiGiaDinh(covariant TrangThaiGiaDinhModel? value) =>
      RealmObjectBase.set(this, 'trangThaiGiaDinh', value);

  @override
  RealmList<ThongTinHinhXamModel> get hinhXam =>
      RealmObjectBase.get<ThongTinHinhXamModel>(this, 'hinhXam')
          as RealmList<ThongTinHinhXamModel>;
  @override
  set hinhXam(covariant RealmList<ThongTinHinhXamModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<MangXaHoiModel> get mangXaHoi =>
      RealmObjectBase.get<MangXaHoiModel>(this, 'mangXaHoi')
          as RealmList<MangXaHoiModel>;
  @override
  set mangXaHoi(covariant RealmList<MangXaHoiModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  ThongTinCongViecModel? get congViec =>
      RealmObjectBase.get<ThongTinCongViecModel>(this, 'congViec')
          as ThongTinCongViecModel?;
  @override
  set congViec(covariant ThongTinCongViecModel? value) =>
      RealmObjectBase.set(this, 'congViec', value);

  @override
  RealmList<ThanhVienGiaDinhModel> get thanhVienGiaDinh =>
      RealmObjectBase.get<ThanhVienGiaDinhModel>(this, 'thanhVienGiaDinh')
          as RealmList<ThanhVienGiaDinhModel>;
  @override
  set thanhVienGiaDinh(covariant RealmList<ThanhVienGiaDinhModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<ViPhamPhapLuatModel> get viPhamPhapLuat =>
      RealmObjectBase.get<ViPhamPhapLuatModel>(this, 'viPhamPhapLuat')
          as RealmList<ViPhamPhapLuatModel>;
  @override
  set viPhamPhapLuat(covariant RealmList<ViPhamPhapLuatModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  RealmList<DiNuocNgoaiModel> get diNuocNgoai =>
      RealmObjectBase.get<DiNuocNgoaiModel>(this, 'diNuocNgoai')
          as RealmList<DiNuocNgoaiModel>;
  @override
  set diNuocNgoai(covariant RealmList<DiNuocNgoaiModel> value) =>
      throw RealmUnsupportedSetError();

  @override
  VoChongConCaiModel? get voChongConCai =>
      RealmObjectBase.get<VoChongConCaiModel>(this, 'voChongConCai')
          as VoChongConCaiModel?;
  @override
  set voChongConCai(covariant VoChongConCaiModel? value) =>
      RealmObjectBase.set(this, 'voChongConCai', value);

  @override
  LichSuGiaDinhDacBietModel? get lichSuGiaDinhDacBiet =>
      RealmObjectBase.get<LichSuGiaDinhDacBietModel>(
          this, 'lichSuGiaDinhDacBiet') as LichSuGiaDinhDacBietModel?;
  @override
  set lichSuGiaDinhDacBiet(covariant LichSuGiaDinhDacBietModel? value) =>
      RealmObjectBase.set(this, 'lichSuGiaDinhDacBiet', value);

  @override
  ThongTinCCCDModel? get cccd =>
      RealmObjectBase.get<ThongTinCCCDModel>(this, 'cccd')
          as ThongTinCCCDModel?;
  @override
  set cccd(covariant ThongTinCCCDModel? value) =>
      RealmObjectBase.set(this, 'cccd', value);

  @override
  ThongTinBoSungModel? get thongTinBoSung =>
      RealmObjectBase.get<ThongTinBoSungModel>(this, 'thongTinBoSung')
          as ThongTinBoSungModel?;
  @override
  set thongTinBoSung(covariant ThongTinBoSungModel? value) =>
      RealmObjectBase.set(this, 'thongTinBoSung', value);

  @override
  Stream<RealmObjectChanges<CanBoModel>> get changes =>
      RealmObjectBase.getChanges<CanBoModel>(this);

  @override
  Stream<RealmObjectChanges<CanBoModel>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<CanBoModel>(this, keyPaths);

  @override
  CanBoModel freeze() => RealmObjectBase.freezeObject<CanBoModel>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'canBoCode': canBoCode.toEJson(),
      'hoTen': hoTen.toEJson(),
      'gioiTinh': gioiTinh.toEJson(),
      'ngaySinh': ngaySinh.toEJson(),
      'soDienThoai': soDienThoai.toEJson(),
      'email': email.toEJson(),
      'anhChanDung': anhChanDung.toEJson(),
      'danToc': danToc.toEJson(),
      'tonGiao': tonGiao.toEJson(),
      'trinhDoVanHoa': trinhDoVanHoa.toEJson(),
      'laDangVien': laDangVien.toEJson(),
      'ngayVaoDang': ngayVaoDang.toEJson(),
      'capUy': capUy.toEJson(),
      'laDoanVien': laDoanVien.toEJson(),
      'ngayVaoDoan': ngayVaoDoan.toEJson(),
      'capBac': capBac.toEJson(),
      'chucVu': chucVu.toEJson(),
      'cnqs': cnqs.toEJson(),
      'nhapngu': nhapngu.toEJson(),
      'xuatNgu': xuatNgu.toEJson(),
      'unit': unit.toEJson(),
      'sucKhoe': sucKhoe.toEJson(),
      'diaChiList': diaChiList.toEJson(),
      'hocVan': hocVan.toEJson(),
      'thoiQuen': thoiQuen.toEJson(),
      'trangThaiGiaDinh': trangThaiGiaDinh.toEJson(),
      'hinhXam': hinhXam.toEJson(),
      'mangXaHoi': mangXaHoi.toEJson(),
      'congViec': congViec.toEJson(),
      'thanhVienGiaDinh': thanhVienGiaDinh.toEJson(),
      'viPhamPhapLuat': viPhamPhapLuat.toEJson(),
      'diNuocNgoai': diNuocNgoai.toEJson(),
      'voChongConCai': voChongConCai.toEJson(),
      'lichSuGiaDinhDacBiet': lichSuGiaDinhDacBiet.toEJson(),
      'cccd': cccd.toEJson(),
      'thongTinBoSung': thongTinBoSung.toEJson(),
    };
  }

  static EJsonValue _toEJson(CanBoModel value) => value.toEJson();
  static CanBoModel _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'canBoCode': EJsonValue canBoCode,
        'hoTen': EJsonValue hoTen,
        'gioiTinh': EJsonValue gioiTinh,
        'ngaySinh': EJsonValue ngaySinh,
        'soDienThoai': EJsonValue soDienThoai,
        'email': EJsonValue email,
      } =>
        CanBoModel(
          fromEJson(id),
          fromEJson(canBoCode),
          fromEJson(hoTen),
          fromEJson(gioiTinh),
          fromEJson(ngaySinh),
          fromEJson(soDienThoai),
          fromEJson(email),
          anhChanDung: fromEJson(ejson['anhChanDung']),
          danToc: fromEJson(ejson['danToc']),
          tonGiao: fromEJson(ejson['tonGiao']),
          trinhDoVanHoa: fromEJson(ejson['trinhDoVanHoa']),
          laDangVien: fromEJson(ejson['laDangVien']),
          ngayVaoDang: fromEJson(ejson['ngayVaoDang']),
          capUy: fromEJson(ejson['capUy']),
          laDoanVien: fromEJson(ejson['laDoanVien']),
          ngayVaoDoan: fromEJson(ejson['ngayVaoDoan']),
          capBac: fromEJson(ejson['capBac']),
          chucVu: fromEJson(ejson['chucVu']),
          cnqs: fromEJson(ejson['cnqs']),
          nhapngu: fromEJson(ejson['nhapngu']),
          xuatNgu: fromEJson(ejson['xuatNgu']),
          unit: fromEJson(ejson['unit']),
          sucKhoe: fromEJson(ejson['sucKhoe']),
          diaChiList: fromEJson(ejson['diaChiList']),
          hocVan: fromEJson(ejson['hocVan']),
          thoiQuen: fromEJson(ejson['thoiQuen']),
          trangThaiGiaDinh: fromEJson(ejson['trangThaiGiaDinh']),
          hinhXam: fromEJson(ejson['hinhXam']),
          mangXaHoi: fromEJson(ejson['mangXaHoi']),
          congViec: fromEJson(ejson['congViec']),
          thanhVienGiaDinh: fromEJson(ejson['thanhVienGiaDinh']),
          viPhamPhapLuat: fromEJson(ejson['viPhamPhapLuat']),
          diNuocNgoai: fromEJson(ejson['diNuocNgoai']),
          voChongConCai: fromEJson(ejson['voChongConCai']),
          lichSuGiaDinhDacBiet: fromEJson(ejson['lichSuGiaDinhDacBiet']),
          cccd: fromEJson(ejson['cccd']),
          thongTinBoSung: fromEJson(ejson['thongTinBoSung']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(CanBoModel._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
        ObjectType.realmObject, CanBoModel, 'CanBoModel', [
      SchemaProperty('id', RealmPropertyType.objectid, primaryKey: true),
      SchemaProperty('canBoCode', RealmPropertyType.string,
          indexType: RealmIndexType.regular),
      SchemaProperty('hoTen', RealmPropertyType.string),
      SchemaProperty('gioiTinh', RealmPropertyType.string),
      SchemaProperty('ngaySinh', RealmPropertyType.timestamp),
      SchemaProperty('soDienThoai', RealmPropertyType.string),
      SchemaProperty('email', RealmPropertyType.string),
      SchemaProperty('anhChanDung', RealmPropertyType.int,
          collectionType: RealmCollectionType.list),
      SchemaProperty('danToc', RealmPropertyType.string, optional: true),
      SchemaProperty('tonGiao', RealmPropertyType.string, optional: true),
      SchemaProperty('trinhDoVanHoa', RealmPropertyType.string, optional: true),
      SchemaProperty('laDangVien', RealmPropertyType.bool, optional: true),
      SchemaProperty('ngayVaoDang', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('capUy', RealmPropertyType.string, optional: true),
      SchemaProperty('laDoanVien', RealmPropertyType.bool, optional: true),
      SchemaProperty('ngayVaoDoan', RealmPropertyType.timestamp,
          optional: true),
      SchemaProperty('capBac', RealmPropertyType.string, optional: true),
      SchemaProperty('chucVu', RealmPropertyType.string, optional: true),
      SchemaProperty('cnqs', RealmPropertyType.string, optional: true),
      SchemaProperty('nhapngu', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('xuatNgu', RealmPropertyType.timestamp, optional: true),
      SchemaProperty('unit', RealmPropertyType.object,
          optional: true, linkTarget: 'UnitModel'),
      SchemaProperty('sucKhoe', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinSucKhoeModel'),
      SchemaProperty('diaChiList', RealmPropertyType.object,
          linkTarget: 'DiaChiModel', collectionType: RealmCollectionType.list),
      SchemaProperty('hocVan', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinHocVanModel'),
      SchemaProperty('thoiQuen', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinThoiQuenModel'),
      SchemaProperty('trangThaiGiaDinh', RealmPropertyType.object,
          optional: true, linkTarget: 'TrangThaiGiaDinhModel'),
      SchemaProperty('hinhXam', RealmPropertyType.object,
          linkTarget: 'ThongTinHinhXamModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('mangXaHoi', RealmPropertyType.object,
          linkTarget: 'MangXaHoiModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('congViec', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinCongViecModel'),
      SchemaProperty('thanhVienGiaDinh', RealmPropertyType.object,
          linkTarget: 'ThanhVienGiaDinhModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('viPhamPhapLuat', RealmPropertyType.object,
          linkTarget: 'ViPhamPhapLuatModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('diNuocNgoai', RealmPropertyType.object,
          linkTarget: 'DiNuocNgoaiModel',
          collectionType: RealmCollectionType.list),
      SchemaProperty('voChongConCai', RealmPropertyType.object,
          optional: true, linkTarget: 'VoChongConCaiModel'),
      SchemaProperty('lichSuGiaDinhDacBiet', RealmPropertyType.object,
          optional: true, linkTarget: 'LichSuGiaDinhDacBietModel'),
      SchemaProperty('cccd', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinCCCDModel'),
      SchemaProperty('thongTinBoSung', RealmPropertyType.object,
          optional: true, linkTarget: 'ThongTinBoSungModel'),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
