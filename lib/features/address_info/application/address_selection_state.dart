// lib/features/giahdinh/domain/address_selection_state.dart

import 'package:flutter_riverpod/legacy.dart';
import 'package:realm/realm.dart';

import '../../../data/models/06_dia_chi_model.dart';
import '../../../data/models/province_model.dart';
import '../../../data/models/commune_model.dart';
import '../../../utils/enums/address_type_enum.dart';
import 'address_selection_notifier.dart';

// 💡 Lưu ý: Cần đảm bảo các file ProvinceModel và CommuneModel nằm ở đường dẫn tương đối chính xác.

class AddressSelectionState {
  final ProvinceModel? selectedProvince;
  final CommuneModel? selectedCommune;

  AddressSelectionState({
    this.selectedProvince,
    this.selectedCommune,
  });

  // Phương thức copyWith giúp cập nhật trạng thái mới mà không làm thay đổi các trường khác
  AddressSelectionState copyWith({
    ProvinceModel? selectedProvince,
    CommuneModel? selectedCommune,
  }) {
    return AddressSelectionState(
      // Sử dụng toán tử ?? để giữ lại giá trị cũ nếu giá trị mới là null
      selectedProvince: selectedProvince ?? this.selectedProvince,
      selectedCommune: selectedCommune ?? this.selectedCommune,
    );
  }

  // 🌟 PHƯƠNG THỨC MỚI: TẠO VÀ THÊM ĐỊA CHỈ THƯỜNG TRÚ TỪ DỮ LIỆU QUÉT 🌟
  // Thêm callback để cập nhật danh sách (đây là cách Riverpod nói chuyện với Provider cũ)
  void addPermanentAddressFromScan({
    required ProvinceModel? province,
    required CommuneModel? commune,
    required String? chiTietThon, // Ví dụ: Lấy Thôn/Số nhà từ kết quả quét
    required List<DiaChiModel>
        currentList, // Danh sách hiện tại từ CanBoNotifier
    required Function(List<DiaChiModel>)
        onListChangedCallback, // Callback cập nhật CanBoNotifier
  }) {
    if (province == null || commune == null) {
      // Không đủ dữ liệu để tạo địa chỉ
      return;
    }

    // 1. Xác định loại địa chỉ
    const targetType = AddressType.thuongTru;

    // 2. Kiểm tra nếu Địa chỉ Thường trú đã tồn tại
    final exists =
        currentList.any((a) => a.loaiDiaChi?.toAddressType() == targetType);
    if (exists) {
      // Tùy chọn: Xử lý ghi đè hoặc bỏ qua nếu đã tồn tại
      print('Địa chỉ Thường trú đã tồn tại, bỏ qua việc thêm tự động.');
      return;
    }

    // 3. Tạo DiaChiModel mới
    final newAddress = DiaChiModel(
      ObjectId(), // ID mới
      loaiDiaChi: targetType.value,
      tinhCode: province.code,
      tinhName: province.name,
      xaCode: commune.code,
      xaName: commune.name,
      // Giả sử chi tiết thôn/số nhà cũng được quét
      thon: chiTietThon,
      // Các trường khác (huyện, v.v.)
    );

    // 4. Cập nhật danh sách và gọi callback
    final updatedList = List<DiaChiModel>.from(currentList);
    updatedList.add(newAddress);

    // 🌟 GỌI CALLBACK CỦA DiaChiListWidget 🌟
    onListChangedCallback(updatedList);
  }
}

final addressSelectionProvider =
    StateNotifierProvider<AddressSelectionNotifier, AddressSelectionState>(
  (ref) => AddressSelectionNotifier(),
);
