// lib/features/unit_management/presentation/widgets/add_unit_form_widget.dart (SỬA LỖI)

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart'; // 🌟 CẦN IMPORT REALM CHO OBJECTID 🌟

import '../../../../data/models/02_unit_model.dart';
import '../../application/unit_providers.dart';

class AddUnitFormWidget extends ConsumerStatefulWidget {
  final UnitModel? unitToEdit;
  // 🌟 SỬA: Dùng ObjectId? để truyền ID đơn vị cha được chọn từ bên ngoài 🌟
  final ObjectId? parentUnitId;

  const AddUnitFormWidget({
    super.key,
    this.unitToEdit,
    this.parentUnitId,
  });

  @override
  ConsumerState<AddUnitFormWidget> createState() => _AddUnitFormWidgetState();
}

class _AddUnitFormWidgetState extends ConsumerState<AddUnitFormWidget> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;

  // 🌟 SỬA: Dùng ObjectId? để quản lý giá trị Dropdown 🌟
  ObjectId? _selectedParentUnitId;

  late final bool _isEditing;

  @override
  void initState() {
    super.initState();

    _isEditing = widget.unitToEdit != null;

    // 🌟 KHỞI TẠO CONTROLLERS 🌟
    _nameController =
        TextEditingController(text: widget.unitToEdit?.tenDonVi ?? '');
    _codeController =
        TextEditingController(text: widget.unitToEdit?.maDonVi ?? '');

    // 🌟 KHỞI TẠO ID ĐƠN VỊ CHA 🌟
    if (_isEditing) {
      _selectedParentUnitId = widget.unitToEdit!.parentUnit?.id;
    } else if (widget.parentUnitId != null) {
      // 🌟 Dùng parentUnitId được truyền vào từ RecursiveUnitTile 🌟
      _selectedParentUnitId = widget.parentUnitId;
    } else {
      _selectedParentUnitId = null;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _submitForm(List<UnitModel> allUnits) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final unitNotifier = ref.read(unitNotifierProvider.notifier);

    // 🌟 TÌM ĐỐI TƯỢNG UNITMODEL DỰA TRÊN ID ĐƯỢC CHỌN 🌟
    UnitModel? newParentUnitObject;
    if (_selectedParentUnitId != null) {
      // Tìm đối tượng trong danh sách TẤT CẢ đơn vị
      try {
        newParentUnitObject =
            allUnits.firstWhere((u) => u.id == _selectedParentUnitId);
      } catch (e) {
        // Xử lý nếu không tìm thấy, thường không xảy ra nếu dữ liệu sạch
        print('Không tìm thấy đơn vị cha với ID $_selectedParentUnitId');
      }
    }

    if (_isEditing) {
      // LOGIC SỬA ĐƠN VỊ
      unitNotifier.updateUnit(
        widget.unitToEdit!,
        _nameController.text.trim(),
        _codeController.text.trim(),
        newParentUnitObject, // 🌟 TRUYỀN ĐỐI TƯỢNG UNITMODEL 🌟
      );
    } else {
      // LOGIC THÊM MỚI ĐƠN VỊ
      unitNotifier.addUnit(
        _nameController.text.trim(),
        _codeController.text.trim(),
        newParentUnitObject, // 🌟 TRUYỀN ĐỐI TƯỢNG UNITMODEL 🌟
      );
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    // 🌟 SỬA LỖI NGUỒN DỮ LIỆU: LẮNG NGHE allUnitsProvider 🌟
    final allUnitsAsyncValue = ref.watch(allUnitsProvider);

    return allUnitsAsyncValue.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(20.0),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, s) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text('Lỗi tải dữ liệu: $e'),
      ),
      data: (allUnits) {
        // Lọc danh sách đơn vị cha: không bao gồm chính đơn vị đang sửa
        final parentUnits =
            allUnits.where((u) => u.id != widget.unitToEdit?.id).toList();

        // 🌟 TẠO ITEMS VỚI VALUE LÀ ObjectId? 🌟
        final List<DropdownMenuItem<ObjectId?>> dropdownItems = [
          // Option cho Đơn vị Gốc (value: null)
          const DropdownMenuItem<ObjectId?>(
            value: null,
            child: Text('--- Đơn vị Gốc (Root Unit) ---'),
          ),
          // Các đơn vị cha khác
          ...parentUnits.map((unit) {
            // Dùng extension .depth để thụt lề
            final indent = '— ' * (unit.depth - 1);
            return DropdownMenuItem<ObjectId?>(
              value: unit.id, // 🌟 PHẢI DÙNG unit.id 🌟
              child: Text('$indent${unit.tenDonVi}'),
            );
          }),
        ];

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 16,
                left: 16,
                right: 16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 🌟 SỬA DROP DOWN: KIỂU DỮ LIỆU LÀ ObjectId? 🌟
                  DropdownButtonFormField<ObjectId?>(
                    decoration: const InputDecoration(
                        labelText: 'Đơn Vị Cha (Optional)'),
                    value: _selectedParentUnitId, // 🌟 Dùng ID 🌟
                    items: dropdownItems,
                    onChanged: (ObjectId? newValue) {
                      setState(() {
                        _selectedParentUnitId = newValue; // Lưu ID
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Tên Đơn vị
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Tên Đơn Vị'),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Vui lòng nhập Tên Đơn Vị.'
                            : null,
                  ),
                  const SizedBox(height: 12),

                  // Mã Đơn vị (Code)
                  TextFormField(
                    controller: _codeController,
                    decoration: const InputDecoration(labelText: 'Mã Đơn Vị'),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Vui lòng nhập Mã Đơn Vị.'
                            : null,
                  ),
                  const SizedBox(height: 24),

                  // Nút Thao tác
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Hủy'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        // 🌟 TRUYỀN allUnits KHI SUBMIT ĐỂ TÌM ĐỐI TƯỢNG CHA 🌟
                        onPressed: () => _submitForm(allUnits),
                        child: Text(_isEditing ? 'Lưu Thay Đổi' : 'Thêm'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
