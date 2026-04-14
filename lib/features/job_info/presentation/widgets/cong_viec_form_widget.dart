// lib/features/job_info/presentation/widgets/cong_viec_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../common/widgets/quick_autofill_text_field.dart';

import '../../../../data/models/13_thong_tin_cong_viec_model.dart';
import '../../../../utils/enums/cong_viec_enum.dart';

class ThongTinCongViecFormWidget extends StatefulWidget {
  final ThongTinCongViecModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(ThongTinCongViecModel) onDataChanged;

  const ThongTinCongViecFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<ThongTinCongViecFormWidget> createState() =>
      _ThongTinCongViecFormWidgetState();
}

class _ThongTinCongViecFormWidgetState
    extends State<ThongTinCongViecFormWidget> {
  // Controllers cho các trường String/Number (Đã loại bỏ congViec và nangKhieu)
  final _thuNhapController = TextEditingController();
  final _nangKhieuController = TextEditingController();
  final _moTaNangKhieuController = TextEditingController();

  // Biến State mới cho Enum
  CongViec? _selectedCongViec; // <--- Bổ sung

  // Trạng thái cho Checkbox
  bool _lamAnXa = false;

  // Hàm tạo ra hoặc cập nhật Model
  void _updateModel() {
    // Lấy giá trị String của Enum để lưu vào Realm
    final congViecValue = _selectedCongViec?.value ?? ''; // <--- Cập nhật

    final updatedModel = ThongTinCongViecModel(
      widget.initialData?.id ?? ObjectId(),
      congViecValue, // Dùng giá trị Enum
      _lamAnXa,
      double.tryParse(_thuNhapController.text) ?? 0.0,

      // Gán giá trị Enum
      nangKhieu: _nangKhieuController.text.trim(),

      moTaNangKhieu: _moTaNangKhieuController.text.trim().isEmpty
          ? null
          : _moTaNangKhieuController.text.trim(),
    );

    // Gửi Model mới/cập nhật lên cho CanBoDetailPage
    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;

      // Khởi tạo Enum từ giá trị String trong Realm (sử dụng Extension)
      _selectedCongViec = data.congViec.toCongViec(); // <--- Cập nhật
      _nangKhieuController.text = data.nangKhieu.toString(); // <--- Cập nhật

      _thuNhapController.text = data.thuNhap.toString();
      _lamAnXa = data.lamAnXa;

      _moTaNangKhieuController.text = data.moTaNangKhieu ?? '';
    }

    // Thêm Listeners cho Controllers
    _thuNhapController.addListener(_updateModel);
    _moTaNangKhieuController.addListener(_updateModel);

    // Đã loại bỏ: _congViecController.addListener(_updateModel);
    // Đã loại bỏ: _nangKhieuController.addListener(_updateModel);

    // Đảm bảo cập nhật model khi khởi tạo (khi dữ liệu null)
    if (widget.initialData == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateModel());
    }
  }

  @override
  void dispose() {
    // Đã loại bỏ: _congViecController.dispose();
    _thuNhapController.dispose();
    // Đã loại bỏ: _nangKhieuController.dispose();
    _moTaNangKhieuController.dispose();
    super.dispose();
  }

  // Hàm xử lý Checkbox (gọi _updateModel sau khi setState)
  void _onCheckboxChanged(bool? newValue, Function(bool) setter) {
    if (newValue != null) {
      setState(() {
        setter(newValue);
      });
      _updateModel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- DROPDOWN CÔNG VIỆC/NGHỀ NGHIỆP ---
        DropdownButtonFormField<CongViec>(
          value: _selectedCongViec,
          decoration:
              const InputDecoration(labelText: 'Loại Công Việc/Nghề Nghiệp'),
          items: CongViec.values.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item.displayName),
            );
          }).toList(),
          onChanged: (CongViec? newValue) {
            setState(() {
              _selectedCongViec = newValue;
              _updateModel(); // Cập nhật model
            });
          },
          validator: (v) => v == null ? 'Vui lòng chọn công việc.' : null,
        ),

        TextFormField(
          controller: _thuNhapController,
          decoration: const InputDecoration(
              labelText: 'Thu Nhập Bình Quân (VND/tháng)'),
          keyboardType: TextInputType.number,
        ),

        CheckboxListTile(
          title: const Text('Có làm ăn xa khỏi nơi cư trú không?'),
          value: _lamAnXa,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _lamAnXa = val),
        ),

        const Divider(height: 30),

        // --- DROPDOWN NĂNG KHIẾU ---
        QuickAutofillTextField(
          controller: _nangKhieuController,
          suggestionKey: 'nang_khieu',
          labelText: 'Năng Khiếu (Ca hát, Thể thao,...)',
        ),

        QuickAutofillTextField(
          controller: _moTaNangKhieuController,
          suggestionKey: 'mo_ta_nang_khieu',
          labelText: 'Mô tả chi tiết năng khiếu',
        ),
      ],
    );
  }
}
