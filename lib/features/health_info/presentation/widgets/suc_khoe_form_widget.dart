// lib/features/health_info/presentation/widgets/suc_khoe_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/03_thong_tin_suc_khoe_model.dart';
import '../../../../utils/enums/loai_suc_khoe_enum.dart';

class SucKhoeFormWidget extends StatefulWidget {
  final ThongTinSucKhoeModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(ThongTinSucKhoeModel) onDataChanged;

  const SucKhoeFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<SucKhoeFormWidget> createState() => _SucKhoeFormWidgetState();
}

class _SucKhoeFormWidgetState extends State<SucKhoeFormWidget> {
  final _chieuCaoController = TextEditingController();
  final _canNangController = TextEditingController();
  final _benhDangMacController = TextEditingController();

  // Biến State mới cho Enum
  LoaiSucKhoe? _selectedLoaiSucKhoe; // <--- Bổ sung

  // Tên hàm chung để tạo ra hoặc cập nhật Model
  void _updateModel() {
    // Lấy ID của Enum, dùng 0 hoặc giá trị mặc định nếu chưa chọn
    final loaiSucKhoeId = _selectedLoaiSucKhoe?.id ?? 0; // <--- Cập nhật

    // Lấy ID cũ nếu là cập nhật
    final id = widget.initialData?.id ?? ObjectId();

    final updatedModel = ThongTinSucKhoeModel(
      id,
      loaiSucKhoeId, // <--- Dùng giá trị ID từ Enum
      double.tryParse(_chieuCaoController.text) ?? 0.0,
      double.tryParse(_canNangController.text) ?? 0.0,
      _benhDangMacController.text,
    );

    // Gửi Model mới/cập nhật lên cho CanBoDetailPage
    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;

      // Khởi tạo Enum từ giá trị ID (int) trong Model (sử dụng Extension)
      // Giả sử data.loaiSucKhoe là trường int trong Model Realm
      _selectedLoaiSucKhoe = data.loaiSucKhoe.toLoaiSucKhoe(); // <--- Cập nhật

      _chieuCaoController.text = data.chieuCao.toString();
      _canNangController.text = data.canNang.toString();
      _benhDangMacController.text = data.benhDangMac;
    }

    // Lắng nghe sự thay đổi của TextFields để cập nhật Model liên tục
    _chieuCaoController.addListener(_updateModel);
    _canNangController.addListener(_updateModel);
    _benhDangMacController.addListener(_updateModel);
  }

  @override
  void dispose() {
    _chieuCaoController.dispose();
    _canNangController.dispose();
    _benhDangMacController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- DROPDOWN PHÂN LOẠI SỨC KHỎE ---
        DropdownButtonFormField<LoaiSucKhoe>(
          value: _selectedLoaiSucKhoe,
          decoration: const InputDecoration(labelText: 'Phân Loại Sức Khỏe'),
          items: LoaiSucKhoe.values.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item.description), // Dùng description để hiển thị
            );
          }).toList(),
          onChanged: (LoaiSucKhoe? newValue) {
            setState(() {
              _selectedLoaiSucKhoe = newValue;
              // Gọi updateModel ngay khi chọn để cập nhật ID vào Model
              _updateModel();
            });
          },
          validator: (v) => v == null ? 'Vui lòng chọn loại sức khỏe.' : null,
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _chieuCaoController,
                decoration: const InputDecoration(labelText: 'Chiều Cao (cm)'),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _canNangController,
                decoration: const InputDecoration(labelText: 'Cân Nặng (kg)'),
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        TextFormField(
          controller: _benhDangMacController,
          decoration: const InputDecoration(labelText: 'Bệnh Đang Mắc'),
        ),
      ],
    );
  }
}
