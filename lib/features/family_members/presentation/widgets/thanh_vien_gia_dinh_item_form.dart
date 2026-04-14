// lib/features/family_members/presentation/widgets/thanh_vien_gia_dinh_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/04_thanh_vien_gia_dinh_model.dart';
import '../../../../utils/enums/cong_viec_enum.dart';
import '../../../../utils/enums/quan_he_enum.dart';

class ThanhVienGiaDinhItemForm extends StatefulWidget {
  final ThanhVienGiaDinhModel? initialData; // Dùng cho chế độ Sửa

  const ThanhVienGiaDinhItemForm({this.initialData, super.key});

  @override
  State<ThanhVienGiaDinhItemForm> createState() =>
      _ThanhVienGiaDinhItemFormState();
}

class _ThanhVienGiaDinhItemFormState extends State<ThanhVienGiaDinhItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _hoTenController = TextEditingController();
  final _ngaySinhController = TextEditingController();
  final _thoiGianMatController = TextEditingController();
  final _soDienThoaiController = TextEditingController();

  // Biến State mới cho Enum
  QuanHe? _selectedQuanHe;
  CongViec? _selectedCongViec;

  bool _daMat = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _hoTenController.text = data.hoTen;

      // Khởi tạo Enum từ giá trị String trong Realm (sử dụng Extension)
      _selectedQuanHe = data.quanHe.toQuanHe();
      _selectedCongViec = data.ngheNghiep.toCongViec();

      _ngaySinhController.text = data.ngaySinh ?? '';
      _thoiGianMatController.text = data.thoiGianMat ?? '';
      _soDienThoaiController.text = data.soDienThoai ?? '';
      _daMat = data.daMat;
    }
  }

  @override
  void dispose() {
    _hoTenController.dispose();
    _ngaySinhController.dispose();
    _thoiGianMatController.dispose();
    _soDienThoaiController.dispose();
    super.dispose();
  }

  // Hàm tạo ra Model mới từ dữ liệu form
  ThanhVienGiaDinhModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    // Lấy giá trị String của Enum để lưu vào Realm (dùng toán tử ?? để tránh null)
    final quanHeValue = _selectedQuanHe?.value ?? '';
    final congViecValue = _selectedCongViec?.value ?? '';

    return ThanhVienGiaDinhModel(
      id,
      _hoTenController.text.trim(),
      quanHeValue, // Dùng giá trị Enum
      ngaySinh: _ngaySinhController.text.trim().isEmpty
          ? null
          : _ngaySinhController.text.trim(),
      ngheNghiep:
          congViecValue.isEmpty ? null : congViecValue, // Dùng giá trị Enum
      _daMat,
      thoiGianMat: _thoiGianMatController.text.trim().isEmpty
          ? null
          : _thoiGianMatController.text.trim(),
      soDienThoai: _soDienThoaiController.text.trim().isEmpty
          ? null
          : _soDienThoaiController.text.trim(),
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
            TextFormField(
              controller: _hoTenController,
              decoration: const InputDecoration(labelText: 'Họ Tên'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập họ tên.' : null,
            ),

            // --- THAY THẾ CHO _quanHeController ---
            DropdownButtonFormField<QuanHe>(
              value: _selectedQuanHe,
              decoration: const InputDecoration(labelText: 'Mối Quan Hệ'),
              items: QuanHe.values.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item.displayName), // Dùng displayName để hiển thị
                );
              }).toList(),
              onChanged: (QuanHe? newValue) {
                setState(() {
                  _selectedQuanHe = newValue;
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn mối quan hệ.' : null,
            ),

            TextFormField(
              controller: _ngaySinhController,
              decoration: const InputDecoration(labelText: 'Ngày Sinh'),
            ),

            // --- THAY THẾ CHO _ngheNghiepController ---
            DropdownButtonFormField<CongViec>(
              value: _selectedCongViec,
              decoration: const InputDecoration(labelText: 'Nghề Nghiệp'),
              items: CongViec.values.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item.displayName), // Dùng displayName để hiển thị
                );
              }).toList(),
              onChanged: (CongViec? newValue) {
                setState(() {
                  _selectedCongViec = newValue;
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn nghề nghiệp.' : null,
            ),

            CheckboxListTile(
              title: const Text('Đã Mất?'),
              value: _daMat,
              onChanged: (bool? newValue) {
                setState(() {
                  _daMat = newValue!;
                });
              },
            ),

            if (_daMat)
              TextFormField(
                controller: _thoiGianMatController,
                decoration: const InputDecoration(labelText: 'Thời Gian Mất'),
              ),

            TextFormField(
              controller: _soDienThoaiController,
              decoration: const InputDecoration(labelText: 'Số Điện Thoại'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Hủy'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Trả về Model đã được xây dựng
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
