// lib/features/violations/presentation/widgets/vi_pham_phap_luat_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../common/widgets/quick_autofill_text_field.dart';

import '../../../../data/models/05_vi_pham_phap_luat_model.dart';
import '../../../../utils/enums/hinh_thuc_xu_ly_enum.dart';
import '../../../../utils/enums/loai_vi_pham_enum.dart';
import '../../../../utils/enums/quan_he_enum.dart';

class ViPhamPhapLuatItemForm extends StatefulWidget {
  final ViPhamPhapLuatModel? initialData; // Dùng cho chế độ Sửa

  const ViPhamPhapLuatItemForm({this.initialData, super.key});

  @override
  State<ViPhamPhapLuatItemForm> createState() => _ViPhamPhapLuatItemFormState();
}

class _ViPhamPhapLuatItemFormState extends State<ViPhamPhapLuatItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _tenNguoiViPhamController = TextEditingController();
  // Controllers cho Enum đã được loại bỏ
  final _thoiGianViPhamController = TextEditingController();
  final _noiDungViPhamController = TextEditingController();
  final _mucDoXuLyController = TextEditingController();
  final _lyDoViPhamController = TextEditingController();
  final _hauQuaController = TextEditingController();
  final _ghiChuThemController = TextEditingController();

  // Biến State mới cho Enum
  QuanHe? _selectedQuanHe;
  LoaiViPham? _selectedLoaiViPham;
  HinhThucXuLy? _selectedHinhThucXuLy;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _tenNguoiViPhamController.text = data.tenNguoiViPham;

      // Khởi tạo Enum từ giá trị String trong Realm (sử dụng Extension)
      _selectedQuanHe = data.quanHe.toQuanHe();
      _selectedLoaiViPham = data.loaiViPham.toLoaiViPham();
      _selectedHinhThucXuLy = data.hinhThucXuLy.toHinhThucXuLy();
      _mucDoXuLyController.text = data.mucDoXuLy;

      _thoiGianViPhamController.text = data.thoiGianViPham;
      _noiDungViPhamController.text = data.noiDungViPham;
      _lyDoViPhamController.text = data.lyDoViPham;
      _hauQuaController.text = data.hauQua;
      _ghiChuThemController.text = data.ghiChuThem;
    }
  }

  @override
  void dispose() {
    _tenNguoiViPhamController.dispose();
    // Đã loại bỏ: _quanHeController.dispose();
    _thoiGianViPhamController.dispose();
    _noiDungViPhamController.dispose();
    // Đã loại bỏ: _hinhThucXuLyController.dispose();
    // Đã loại bỏ: _mucDoXuLyController.dispose();
    // Đã loại bỏ: _loaiViPhamController.dispose();
    _lyDoViPhamController.dispose();
    _hauQuaController.dispose();
    _ghiChuThemController.dispose();
    super.dispose();
  }

  ViPhamPhapLuatModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    // Lấy giá trị String của Enum để lưu vào Realm (dùng toán tử ?? để tránh null)
    final quanHeValue = _selectedQuanHe?.value ?? '';
    final loaiViPhamValue = _selectedLoaiViPham?.value ?? '';
    final hinhThucXuLyValue = _selectedHinhThucXuLy?.value ?? '';

    return ViPhamPhapLuatModel(
      id,
      _tenNguoiViPhamController.text.trim(),
      quanHeValue, // Dùng giá trị Enum
      _thoiGianViPhamController.text.trim(),
      _noiDungViPhamController.text.trim(),
      hinhThucXuLyValue, // Dùng giá trị Enum
      _mucDoXuLyController.text.trim(), // Dùng giá trị Enum
      loaiViPhamValue, // Dùng giá trị Enum
      _lyDoViPhamController.text.trim(),
      _hauQuaController.text.trim(),
      _ghiChuThemController.text.trim(),
    );
  }

  // Widget helper để DRY (Don't Repeat Yourself) code cho Dropdown Enum
  Widget _buildEnumDropdown<T extends Enum>({
    required String label,
    required T? selectedValue,
    required List<T> values,
    required ValueChanged<T?> onChanged,
    required String Function(T) getDisplayName,
    String? Function(T?)? validator,
  }) {
    return DropdownButtonFormField<T>(
      decoration: InputDecoration(labelText: label),
      value: selectedValue,
      items: values.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(getDisplayName(item)),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (v) => validator == null
          ? (v == null ? 'Vui lòng chọn $label.' : null)
          : validator(v),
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
            QuickAutofillTextField(
              controller: _tenNguoiViPhamController,
              suggestionKey: 'ten_nguoi_vi_pham',
              labelText: 'Tên Người Vi Phạm',
            ),

            // --- DROPDOWN QUAN HỆ ---
            _buildEnumDropdown<QuanHe>(
              label: 'Quan Hệ',
              selectedValue: _selectedQuanHe,
              values: QuanHe.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedQuanHe = newValue;
                });
              },
              getDisplayName: (item) => item.displayName,
            ),

            TextFormField(
              controller: _thoiGianViPhamController,
              decoration: const InputDecoration(
                  labelText: 'Thời Gian Vi Phạm (YYYY-MM-DD)'),
              validator: (v) => v!.isEmpty ? 'Không được để trống.' : null,
            ),
            QuickAutofillTextField(
              controller: _noiDungViPhamController,
              suggestionKey: 'noi_dung_vi_pham',
              labelText: 'Nội Dung Vi Phạm',
            ),

            // --- DROPDOWN LOẠI VI PHẠM ---
            _buildEnumDropdown<LoaiViPham>(
              label: 'Loại Vi Phạm',
              selectedValue: _selectedLoaiViPham,
              values: LoaiViPham.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedLoaiViPham = newValue;
                });
              },
              getDisplayName: (item) => item.displayName,
            ),

            // --- DROPDOWN HÌNH THỨC XỬ LÝ ---
            _buildEnumDropdown<HinhThucXuLy>(
              label: 'Hình Thức Xử Lý',
              selectedValue: _selectedHinhThucXuLy,
              values: HinhThucXuLy.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedHinhThucXuLy = newValue;
                });
              },
              getDisplayName: (item) => item.displayName,
            ),

            // --- DROPDOWN MỨC ĐỘ XỬ LÝ ---
            QuickAutofillTextField(
              controller: _mucDoXuLyController,
              suggestionKey: 'muc_do_xu_ly',
              labelText: 'Mức độ xử lý',
            ),

            QuickAutofillTextField(
              controller: _lyDoViPhamController,
              suggestionKey: 'ly_do_vi_pham',
              labelText: 'Lý Do Vi Phạm',
            ),
            QuickAutofillTextField(
              controller: _hauQuaController,
              suggestionKey: 'hau_qua',
              labelText: 'Hậu Quả',
            ),
            QuickAutofillTextField(
              controller: _ghiChuThemController,
              suggestionKey: 'ghi_chu_them',
              labelText: 'Ghi Chú Thêm',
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
