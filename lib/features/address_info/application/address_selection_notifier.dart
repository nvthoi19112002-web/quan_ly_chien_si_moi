// lib/features/giahdinh/application/address_selection_notifier.dart


import 'package:flutter_riverpod/legacy.dart';
import '../../../data/models/province_model.dart';
import '../../../data/models/commune_model.dart';
import 'address_selection_state.dart';

class AddressSelectionNotifier extends StateNotifier<AddressSelectionState> {
  // Khởi tạo trạng thái ban đầu là rỗng
  AddressSelectionNotifier() : super(AddressSelectionState());

  /// Cập nhật địa chỉ sau khi quét CCCD.
  void updateAddressFromScan({
    required ProvinceModel? province,
    required CommuneModel? commune,
  }) {
    state = state.copyWith(
      selectedProvince: province,
      selectedCommune: commune,
    );
  }

  // (Bạn có thể thêm các hàm updateProvince/updateCommune nếu cần quản lý Dropdown riêng biệt)
}

// 🌟 Provider chính thức để các widget có thể lắng nghe 🌟
final addressSelectionProvider =
    StateNotifierProvider<AddressSelectionNotifier, AddressSelectionState>(
  (ref) => AddressSelectionNotifier(),
);
