// lib/features/travel/presentation/widgets/di_nuoc_ngoai_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/12_di_nuoc_ngoai_model.dart';
import '../../../../utils/enums/dien_di_enum.dart';
import '../../../../utils/enums/quan_he_enum.dart';

class DiNuocNgoaiItemForm extends StatefulWidget {
  final DiNuocNgoaiModel? initialData; // Dùng cho chế độ Sửa

  const DiNuocNgoaiItemForm({this.initialData, super.key});

  @override
  State<DiNuocNgoaiItemForm> createState() => _DiNuocNgoaiItemFormState();
}

class _DiNuocNgoaiItemFormState extends State<DiNuocNgoaiItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _hoTenController = TextEditingController();
  // Loại bỏ controllers cho Enum
  final _quocGiaController = TextEditingController();
  final _thoiGianDiController = TextEditingController();
  final _ghiChuController = TextEditingController();

  // Biến State mới cho Enum
  QuanHe? _selectedQuanHe;
  DienDi? _selectedDienDi;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _hoTenController.text = data.hoTen;

      // Khởi tạo Enum từ giá trị String trong Realm (sử dụng Extension)
      _selectedQuanHe = data.quanHe.toQuanHe();
      _selectedDienDi = data.dienDi.toDienDi();

      _quocGiaController.text = data.quocGia;
      _thoiGianDiController.text = data.thoiGianDi;
      _ghiChuController.text = data.ghiChu ?? '';
    }
  }

  @override
  void dispose() {
    _hoTenController.dispose();
    // Đã loại bỏ: _quanHeController.dispose();
    // Đã loại bỏ: _dienDiController.dispose();
    _quocGiaController.dispose();
    _thoiGianDiController.dispose();
    _ghiChuController.dispose();
    super.dispose();
  }

  DiNuocNgoaiModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    // Lấy giá trị String của Enum để lưu vào Realm (dùng toán tử ?? để tránh null)
    final quanHeValue = _selectedQuanHe?.value ?? '';
    final dienDiValue = _selectedDienDi?.value ?? '';

    return DiNuocNgoaiModel(
      id,
      _hoTenController.text.trim(),
      quanHeValue, // Dùng giá trị Enum QuanHe
      dienDiValue, // Dùng giá trị Enum DienDi
      _quocGiaController.text.trim(),
      _thoiGianDiController.text.trim(),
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
            TextFormField(
              controller: _hoTenController,
              decoration: const InputDecoration(labelText: 'Họ Tên người đi'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập họ tên.' : null,
            ),

            // --- DROPDOWN QUAN HỆ ---
            DropdownButtonFormField<QuanHe>(
              value: _selectedQuanHe,
              decoration:
                  const InputDecoration(labelText: 'Quan Hệ với chiến sĩ'),
              items: QuanHe.values.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item.displayName),
                );
              }).toList(),
              onChanged: (QuanHe? newValue) {
                setState(() {
                  _selectedQuanHe = newValue;
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn mối quan hệ.' : null,
            ),

            // --- DROPDOWN DIỆN ĐI ---
            DropdownButtonFormField<DienDi>(
              value: _selectedDienDi,
              decoration: const InputDecoration(
                  labelText: 'Diện Đi (Mục đích xuất cảnh)'),
              items: DienDi.values.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item.value), // Hoặc displayName nếu bạn đã thêm
                );
              }).toList(),
              onChanged: (DienDi? newValue) {
                setState(() {
                  _selectedDienDi = newValue;
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn diện đi.' : null,
            ),

            TextFormField(
              controller: _quocGiaController,
              decoration: const InputDecoration(labelText: 'Quốc Gia'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập quốc gia.' : null,
            ),
            TextFormField(
              controller: _thoiGianDiController,
              decoration: const InputDecoration(
                  labelText: 'Thời Gian Đi (Ví dụ: 2024-05-01 đến 2024-05-15)'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập thời gian.' : null,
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
