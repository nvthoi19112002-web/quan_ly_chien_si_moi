// lib/features/address_info/presentation/widgets/dia_chi_list_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // 🌟 THÊM IMPORT RIVERPOD 🌟

import '../../../../data/models/06_dia_chi_model.dart';
import '../../../../utils/enums/address_type_enum.dart';
import '../../application/address_selection_notifier.dart';
import '../../application/address_selection_state.dart'
    hide addressSelectionProvider;
import 'dia_chi_form_widget.dart';

// 🌟 CHUYỂN TỪ StatefulWidget SANG ConsumerStatefulWidget 🌟
class DiaChiListWidget extends ConsumerStatefulWidget {
  final List<DiaChiModel> initialList;
  final ValueChanged<List<DiaChiModel>> onListChanged;

  const DiaChiListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  ConsumerState<DiaChiListWidget> createState() => _DiaChiListWidgetState();
}

class _DiaChiListWidgetState extends ConsumerState<DiaChiListWidget> {
  late GlobalKey<DiaChiFormWidgetState> _diaChiFormKey;
  late List<DiaChiModel> _addresses;

  @override
  void initState() {
    super.initState();
    _addresses = List.from(widget.initialList);
  }

  Set<AddressType> _getUsedAddressTypes() {
    return _addresses
        .map((e) => e.loaiDiaChi?.toAddressType())
        .whereType<AddressType>()
        .toSet();
  }

  // 🌟 HÀM SỬA ĐỔI: NHẬN DỮ LIỆU ĐỊA CHỈ TỪ QUÉT (TỪ RIVERPOD STATE) 🌟
  void _showAddressDialog({
    DiaChiModel? itemToEdit,
    int? index,
    AddressSelectionState? scannedAddressState, // 🌟 Tham số mới 🌟
  }) async {
    _diaChiFormKey = GlobalKey<DiaChiFormWidgetState>();

    final Set<AddressType> usedTypes = _getUsedAddressTypes();
    final AddressType? currentEditType =
        itemToEdit?.loaiDiaChi?.toAddressType();

    if (currentEditType != null) {
      usedTypes.remove(currentEditType);
    }

    final List<AddressType> finalAvailableTypes = [];
    if (currentEditType != null) {
      finalAvailableTypes.add(currentEditType);
    }

    final availableTypes =
        AddressType.values.where((type) => !usedTypes.contains(type)).toList();
    for (final type in availableTypes) {
      if (type != currentEditType) {
        finalAvailableTypes.add(type);
      }
    }

    if (itemToEdit == null && availableTypes.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content:
                  Text('Không thể thêm: Đã sử dụng hết các loại địa chỉ.')),
        );
      }
      return;
    }

    final newItem = await showDialog<DiaChiModel>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(itemToEdit == null ? 'Thêm Địa Chỉ' : 'Sửa Địa Chỉ'),
          content: SizedBox(
            width: MediaQuery.of(ctx).size.width * 0.8,
            child: DiaChiFormWidget(
              key: _diaChiFormKey,
              initialData: itemToEdit,
              availableAddressTypes: finalAvailableTypes,
              // 🌟 TRUYỀN DỮ LIỆU ĐỊA CHỈ ĐÃ QUÉT VÀO FORM CON 🌟
              scannedProvince: scannedAddressState?.selectedProvince,
              scannedCommune: scannedAddressState?.selectedCommune,
              // Giữ lại onFormLoaded nếu bạn cần logic reset
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                final formState = _diaChiFormKey.currentState;

                if (formState != null && formState.validate()) {
                  final finalModel = formState.getFinalModel();

                  if (finalModel != null) {
                    Navigator.pop(ctx, finalModel);

                    // 🌟 SAU KHI LƯU THÀNH CÔNG, RESET TRẠNG THÁI RIVERPOD 🌟
                    // Ngăn dữ liệu quét hiện ra lần sau
                    ref
                        .read(addressSelectionProvider.notifier)
                        .updateAddressFromScan(
                          province: null,
                          commune: null,
                        );
                  }
                }
              },
              child: const Text('Lưu Địa Chỉ'),
            ),
          ],
        );
      },
    );

    if (newItem != null) {
      setState(() {
        if (itemToEdit == null) {
          _addresses.add(newItem);
        } else {
          _addresses[index!] = newItem;
        }
        widget.onListChanged(_addresses);
      });
    }
  }

  void _deleteAddress(int index) {
    setState(() {
      _addresses.removeAt(index);
      widget.onListChanged(_addresses);
    });
  }

  // 🌟 PHƯƠNG THỨC QUAN TRỌNG NHẤT ĐỂ CẬP NHẬT TỪ WIDGET CHA 🌟
  @override
  void didUpdateWidget(DiaChiListWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Nếu danh sách mới khác danh sách cũ (tham chiếu đối tượng khác nhau)
    // Và kích thước/nội dung có thể khác (thường kiểm tra bằng tham chiếu/độ dài là đủ)
    if (widget.initialList != oldWidget.initialList) {
      setState(() {
        // Cập nhật trạng thái nội bộ bằng danh sách mới
        _addresses = List.from(widget.initialList);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 LẮNG NGHE TRẠNG THÁI ĐỊA CHỈ TỪ RIVERPOD 🌟
    final addressState = ref.watch(addressSelectionProvider);
    final List<DiaChiModel> displayAddresses = widget.initialList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tổng cộng: ${_addresses.length} địa chỉ',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              // 🌟 TRUYỀN DỮ LIỆU ĐÃ QUÉT VÀO HÀM KHI THÊM MỚI 🌟
              onPressed: () =>
                  _showAddressDialog(scannedAddressState: addressState),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (displayAddresses.isEmpty)
          const Center(child: Text('Chưa có địa chỉ nào được thêm.')),
        // Hiển thị danh sách địa chỉ đã lưu
        ...displayAddresses.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return ListTile(
            title: Text('${item.loaiDiaChi} - ${item.tinhName}'),
            subtitle: Text(item.thon ?? 'Chưa có chi tiết'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () =>
                      _showAddressDialog(itemToEdit: item, index: index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _deleteAddress(index),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
