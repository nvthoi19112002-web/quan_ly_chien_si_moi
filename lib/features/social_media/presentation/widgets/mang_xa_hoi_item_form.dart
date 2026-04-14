// lib/features/social_media/presentation/widgets/mang_xa_hoi_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/11_mang_xa_hoi_model.dart';
import '../../../../utils/enums/nen_tang_enum.dart';

class MangXaHoiItemForm extends StatefulWidget {
  final MangXaHoiModel? initialData; // Dùng cho chế độ Sửa

  const MangXaHoiItemForm({this.initialData, super.key});

  @override
  State<MangXaHoiItemForm> createState() => _MangXaHoiItemFormState();
}

class _MangXaHoiItemFormState extends State<MangXaHoiItemForm> {
  final _formKey = GlobalKey<FormState>();
  // Controllers cho Enum đã được loại bỏ
  final _taiKhoanController = TextEditingController();
  final _ghiChuController = TextEditingController();

  // Biến State mới cho Enum
  NenTang? _selectedNenTang; // <--- Bổ sung

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;

      // Khởi tạo Enum từ giá trị String trong Realm (sử dụng Extension)
      _selectedNenTang = data.nenTang.toNenTang(); // <--- Cập nhật

      _taiKhoanController.text = data.taiKhoan;
      _ghiChuController.text = data.ghiChu ?? '';
    }
  }

  @override
  void dispose() {
    // Đã loại bỏ: _nenTangController.dispose();
    _taiKhoanController.dispose();
    _ghiChuController.dispose();
    super.dispose();
  }

  MangXaHoiModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    // Lấy giá trị String của Enum để lưu vào Realm
    final nenTangValue = _selectedNenTang?.value ?? ''; // <--- Cập nhật

    return MangXaHoiModel(
      id,
      nenTangValue, // Dùng giá trị Enum
      _taiKhoanController.text.trim(),
      ghiChu: _ghiChuController.text.trim().isEmpty
          ? null
          : _ghiChuController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // --- DROPDOWN NỀN TẢNG MẠNG XÃ HỘI ---
            DropdownButtonFormField<NenTang>(
              value: _selectedNenTang,
              decoration: const InputDecoration(
                  labelText: 'Nền Tảng (Facebook, Zalo,...)'),
              items: NenTang.values.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item.displayName), // Dùng displayName để hiển thị
                );
              }).toList(),
              onChanged: (NenTang? newValue) {
                setState(() {
                  _selectedNenTang = newValue;
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn nền tảng.' : null,
            ),

            TextFormField(
              controller: _taiKhoanController,
              decoration: const InputDecoration(labelText: 'Tên Tài Khoản/ID'),
              validator: (v) =>
                  v!.isEmpty ? 'Vui lòng nhập tên tài khoản.' : null,
            ),
            TextFormField(
              controller: _ghiChuController,
              decoration: const InputDecoration(labelText: 'Ghi Chú Thêm'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Hủy'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.of(context).pop(_buildModel());
                    }
                  },
                  child: Text(widget.initialData == null ? 'Thêm' : 'Lưu'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
