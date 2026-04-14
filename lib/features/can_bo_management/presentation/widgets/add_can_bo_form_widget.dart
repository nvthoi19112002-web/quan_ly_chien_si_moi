// lib/features/can_bo_management/presentation/widgets/add_can_bo_form_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/models/02_unit_model.dart';
import '../../../unit_management/presentation/widgets/unit_dropdown_widget.dart';
import '../../application/can_bo_providers.dart';

class AddCanBoFormWidget extends ConsumerStatefulWidget {
  const AddCanBoFormWidget({super.key});

  @override
  ConsumerState<AddCanBoFormWidget> createState() => _AddCanBoFormWidgetState();
}

class _AddCanBoFormWidgetState extends ConsumerState<AddCanBoFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _hoTenController = TextEditingController();
  final _maSoController = TextEditingController();
  final _gioiTinhController = TextEditingController(); // Tạm thời
  final _emailController = TextEditingController();

  UnitModel? _selectedUnit; // Trạng thái cho Dropdown

  @override
  void dispose() {
    _hoTenController.dispose();
    _maSoController.dispose();
    _gioiTinhController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _selectedUnit != null) {
      final notifier = ref.read(canBoNotifierProvider.notifier);

      notifier.addCanBo(
        hoTen: _hoTenController.text.trim(),
        maSo: _maSoController.text.trim(),
        unit: _selectedUnit!, // Đơn vị đã chọn

        // Dữ liệu mẫu tạm thời (cần làm form phức tạp hơn để nhập)
        gioiTinh: 'Nam',
        ngaySinh: DateTime(1990, 1, 1),
        soDienThoai: '000000000',
        email: _emailController.text.trim(),
        anhChanDung: null, // Chưa có form nhập ảnh chân dung
        sucKhoe: null, // Chưa có form nhập thông tin sức khỏe
        diaChiList: [], // Chưa có form nhập địa chỉ
        thanhVienGiaDinhList: [], // Chưa có form nhập gia đình
        hocVanList: null, // Chưa có form nhập học vấn
        congViec: null, // Chưa có form nhập công việc
        mangXaHoiList: [], // Chưa có form nhập hành vi xã hội
        lichSuDacBiet: null, // Chưa có form nhập lịch sử đặc biệt
        viPhamPhapLuatList: [], // Chưa có form nhập vi phạm pháp luật
        thoiQuen: null, // Chưa có form nhập thói quen
        trangThaiGiaDinh: null, // Chưa có form nhập trạng thái gia đình
        hinhXamList: [], // Chưa có form nhập hình xăm
        diNuocNgoaiList: [], // Chưa có form nhập đi nước ngoài
        voChongConCai: null, // Chưa có form nhập vợ chồng con cái
        cccd: null, // Chưa có form nhập CCCD
        ttbs: null,
      );

      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _hoTenController,
            decoration: const InputDecoration(labelText: 'Họ Tên'),
            validator: (value) =>
                value!.isEmpty ? 'Vui lòng nhập họ tên.' : null,
          ),
          TextFormField(
            controller: _maSoController,
            decoration: const InputDecoration(labelText: 'Mã Số chiến sĩ'),
            validator: (value) =>
                value!.isEmpty ? 'Vui lòng nhập mã số.' : null,
          ),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            // Có thể thêm validator email ở đây
          ),
          const SizedBox(height: 16),
          // Sử dụng Widget Dropdown để chọn Unit
          UnitDropdownWidget(
            selectedUnit: _selectedUnit,
            onChanged: (UnitModel? newUnit) {
              setState(() {
                _selectedUnit = newUnit;
              });
            },
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Hủy')),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Thêm'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
