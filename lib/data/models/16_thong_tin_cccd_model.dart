import 'package:realm/realm.dart';

part '16_thong_tin_cccd_model.realm.dart';

@RealmModel()
class $ThongTinCCCDModel {
  @PrimaryKey()
  @MapTo('_id')
  late ObjectId id;

  // Thông tin CCCD
  String? soCCCD;
  DateTime? ngayCap;
  String? noiCap;
  DateTime? hanSuDung; // Hạn sử dụng (nếu là CCCD cũ/đã hết hạn)

  // Lưu trữ ảnh (Dạng Binary Data)
  //
  @MapTo('anhMatTruoc')
  late List<int>
      anhMatTruoc; // Lưu dưới dạng List<int> hoặc Uint8List (byte array)

  @MapTo('anhMatSau')
  late List<int> anhMatSau; // Ảnh mặt sau
}

extension ThongTinCCCDModelExtension on ThongTinCCCDModel {
  /// Tạo một bản sao bất biến mới từ Model hiện tại.
  ThongTinCCCDModel copyWith({
    ObjectId? id,
    String? soCCCD,
    DateTime? ngayCap,
    String? noiCap,
    DateTime? hanSuDung,
    Iterable<int>? anhMatTruoc,
    Iterable<int>? anhMatSau,
  }) {
    // SỬ DỤNG .toList() KHI LẤY DỮ LIỆU TỪ REALMLIST
    final newAnhMatTruoc = anhMatTruoc ?? this.anhMatTruoc.toList();
    final newAnhMatSau = anhMatSau ?? this.anhMatSau.toList();

    // SỬ DỤNG .toList() KHI LẤY DỮ LIỆU TỪ REALMLIST TRONG BẢN SAO
    // Lưu ý: Chúng ta không thể sử dụng constructor của Realm Model để tạo bản sao.
    // Cách đúng là tạo một đối tượng mới với các giá trị cũ.

    // Tuy nhiên, vì Realm Models không có constructor cho việc này,
    // chúng ta phải tạo một Model mới và hy vọng Realm sẽ xử lý nó.
    // Dưới đây là cách an toàn nhất cho Realm khi làm việc ngoài Realm.write:

    return ThongTinCCCDModel(
      this.id, // Giữ nguyên ID
      soCCCD: soCCCD ?? this.soCCCD,
      ngayCap: ngayCap ?? this.ngayCap,
      noiCap: noiCap ?? this.noiCap,
      hanSuDung: hanSuDung ?? this.hanSuDung,
      // Khi trả về, chúng ta phải trả về một RealmList/Iterable hợp lệ.
      // Vì Realm Model constructor mong muốn Iterable<int>, chúng ta giữ nguyên.
      anhMatTruoc: newAnhMatTruoc,
      anhMatSau: newAnhMatSau,
    );
  }
}
