// lib/core/base/displayable_enum.dart

/// Giao diện (interface) trừu tượng mà tất cả các enum
/// muốn có thuộc tính displayName cần phải triển khai.
abstract class DisplayableEnum {
  /// Map chứa ánh xạ giữa giá trị enum và tên hiển thị (String).
  Map<dynamic, String> get displayNamesMap;

  /// Giá trị hiện tại của enum (ví dụ: ReportType.conNgoaiHon)
  dynamic get value;
}

/// Mixin chung để cung cấp thuộc tính displayName cho bất kỳ enum nào
/// triển khai DisplayableEnum.
mixin DisplayNameMixin on DisplayableEnum {
  /// Thuộc tính chung để lấy tên hiển thị (display name) từ map.
  String get displayName {
    return displayNamesMap[value] ?? value.toString();
  }
}
