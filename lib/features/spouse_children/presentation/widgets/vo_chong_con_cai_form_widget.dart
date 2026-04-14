// lib/features/spouse_children/presentation/widgets/vo_chong_con_cai_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../common/widgets/quick_autofill_text_field.dart';

import '../../../../data/models/14_vo_chong_con_cai_model.dart';

class VoChongConCaiFormWidget extends StatefulWidget {
  final VoChongConCaiModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(VoChongConCaiModel) onDataChanged;

  const VoChongConCaiFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<VoChongConCaiFormWidget> createState() =>
      _VoChongConCaiFormWidgetState();
}

class _VoChongConCaiFormWidgetState extends State<VoChongConCaiFormWidget> {
  // Controllers cho các trường String
  final _lyDoCoConController = TextEditingController();
  final _tenVoChongController = TextEditingController();
  final _diaChiVoChongController = TextEditingController();
  final _ngheNghiepVoChongController = TextEditingController();
  final _sdtVoChongController = TextEditingController();

  // Trạng thái cho các Checkbox
  bool _daKetHon = false;
  bool _daDangKyKetHon = false;
  bool _coCon = false;
  bool _daDangKyKhaiSinh = false;

  // Hàm tạo ra hoặc cập nhật Model
  void _updateModel() {
    final updatedModel = VoChongConCaiModel(
      widget.initialData?.id ?? ObjectId(),
      _daKetHon,
      _daDangKyKetHon,
      _coCon,
      _daDangKyKhaiSinh,
      lyDoCoCon: _coCon ? _lyDoCoConController.text.trim() : null,
      tenVoChong: _daKetHon ? _tenVoChongController.text.trim() : null,
      diaChiVoChong: _daKetHon ? _diaChiVoChongController.text.trim() : null,
      ngheNghiepVoChong:
          _daKetHon ? _ngheNghiepVoChongController.text.trim() : null,
      sdtVoChong: _daKetHon ? _sdtVoChongController.text.trim() : null,
    );

    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _daKetHon = data.daKetHon;
      _daDangKyKetHon = data.daDangKyKetHon;
      _coCon = data.coCon;
      _daDangKyKhaiSinh = data.daDangKyKhaiSinh;

      _lyDoCoConController.text = data.lyDoCoCon ?? '';
      _tenVoChongController.text = data.tenVoChong ?? '';
      _diaChiVoChongController.text = data.diaChiVoChong ?? '';
      _ngheNghiepVoChongController.text = data.ngheNghiepVoChong ?? '';
      _sdtVoChongController.text = data.sdtVoChong ?? '';
    }

    // Thêm Listeners cho Controllers
    _lyDoCoConController.addListener(_updateModel);
    _tenVoChongController.addListener(_updateModel);
    _diaChiVoChongController.addListener(_updateModel);
    _ngheNghiepVoChongController.addListener(_updateModel);
    _sdtVoChongController.addListener(_updateModel);

    // Đảm bảo cập nhật model khi khởi tạo (khi dữ liệu null)
    if (widget.initialData == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateModel());
    }
  }

  @override
  void dispose() {
    _lyDoCoConController.dispose();
    _tenVoChongController.dispose();
    _diaChiVoChongController.dispose();
    _ngheNghiepVoChongController.dispose();
    _sdtVoChongController.dispose();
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
    return SingleChildScrollView(
      child: Column(
        children: [
          // --- Hôn nhân ---
          CheckboxListTile(
            title: const Text('Đã kết hôn?'),
            value: _daKetHon,
            onChanged: (v) => _onCheckboxChanged(v, (val) => _daKetHon = val),
          ),
          CheckboxListTile(
            title: const Text('Đã đăng ký kết hôn?'),
            value: _daDangKyKetHon,
            onChanged: (v) =>
                _onCheckboxChanged(v, (val) => _daDangKyKetHon = val),
          ),

          if (_daKetHon) ...[
            const Divider(height: 30),
            const Text('Thông tin Vợ/Chồng',
                style: TextStyle(fontWeight: FontWeight.bold)),
            QuickAutofillTextField(
              controller: _tenVoChongController,
              suggestionKey: 'ten_vo_chong',
              labelText: 'Tên Vợ/Chồng',
            ),
            QuickAutofillTextField(
              controller: _ngheNghiepVoChongController,
              suggestionKey: 'nghe_nghiep_vo_chong',
              labelText: 'Nghề Nghiệp Vợ/Chồng',
            ),
            QuickAutofillTextField(
              controller: _diaChiVoChongController,
              suggestionKey: 'dia_chi_vo_chong',
              labelText: 'Địa Chỉ Vợ/Chồng',
            ),
            QuickAutofillTextField(
              controller: _sdtVoChongController,
              suggestionKey: 'sdt_vo_chong',
              labelText: 'Số Điện Thoại Vợ/Chồng',
              keyboardType: TextInputType.phone,
            ),
          ],

          const Divider(height: 30),

          // --- Con cái ---
          CheckboxListTile(
            title: const Text('Có con?'),
            value: _coCon,
            onChanged: (v) => _onCheckboxChanged(v, (val) => _coCon = val),
          ),
          if (_coCon) ...[
            CheckboxListTile(
              title: const Text('Đã đăng ký khai sinh cho con?'),
              value: _daDangKyKhaiSinh,
              onChanged: (v) =>
                  _onCheckboxChanged(v, (val) => _daDangKyKhaiSinh = val),
            ),
            QuickAutofillTextField(
              controller: _lyDoCoConController,
              suggestionKey: 'ly_do_co_con',
              labelText: 'Lý do có con (Nếu cần giải thích)',
            ),
          ],
        ],
      ),
    );
  }
}
