// lib/enums/address_type_enum.dart

enum AddressType {
  queQuan('QueQuan', 'Quê Quán'), // Quê Quán
  choOHienNay('ChoOHienNay', 'Chỗ ở hiện nay'), // Chỗ Ở Hiện Nay
  thuongTru('ThuongTru', 'Địa chỉ thường trú'),
  noiLamViec('NoiLamViec', 'Nơi làm việc'),
  noiSinh('NoiSinh', 'Nơi sinh'); // Nơi Làm Việc (nếu cần)

  final String value;
  final String displayName;
  const AddressType(this.value, this.displayName);
}

// Extension để dễ dàng chuyển đổi từ String trong Realm sang Enum
extension AddressTypeExtension on String {
  AddressType toAddressType() {
    return AddressType.values.firstWhere(
      (e) => e.value == this,
      orElse: () =>
          AddressType.choOHienNay, // Giá trị mặc định nếu không tìm thấy
    );
  }
}
