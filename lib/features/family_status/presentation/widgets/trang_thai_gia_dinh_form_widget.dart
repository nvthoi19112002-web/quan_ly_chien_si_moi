// lib/features/family_status/presentation/widgets/trang_thai_gia_dinh_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/09_trang_thai_gia_dinh_model.dart';

class TrangThaiGiaDinhFormWidget extends StatefulWidget {
  final TrangThaiGiaDinhModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(TrangThaiGiaDinhModel) onDataChanged;

  const TrangThaiGiaDinhFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<TrangThaiGiaDinhFormWidget> createState() =>
      _TrangThaiGiaDinhFormWidgetState();
}

class _TrangThaiGiaDinhFormWidgetState
    extends State<TrangThaiGiaDinhFormWidget> {
  // Controllers cho các trường String/Number
  final _hoanCanhGiaDinhController = TextEditingController();
  final _moTaKhoKhanController = TextEditingController();
  final _thuNhapGiaDinhController = TextEditingController();
  final _lyDoKhoKhanController = TextEditingController();
  final _songVoiAiController = TextEditingController();
  final _lyDoLyHonController = TextEditingController();
  final _laConThuMayController = TextEditingController();

  // Trạng thái cho các Checkbox
  bool _laConNgoaiThu = false;
  bool _boMeDangKyKetHon = false;
  bool _laConNgoaiHon = false;
  bool _boMeLyHon = false;

  // Hàm tạo ra hoặc cập nhật Model
  void _updateModel() {
    final updatedModel = TrangThaiGiaDinhModel(
      widget.initialData?.id ?? ObjectId(),
      _hoanCanhGiaDinhController.text.trim(),
      _songVoiAiController.text.trim(),
      _laConNgoaiThu,
      _boMeDangKyKetHon,
      _laConNgoaiHon,
      _boMeLyHon,
      int.tryParse(_laConThuMayController.text) ?? 0,
      moTaKhoKhan: _moTaKhoKhanController.text.trim().isEmpty
          ? null
          : _moTaKhoKhanController.text.trim(),
      thuNhapGiaDinh: double.tryParse(_thuNhapGiaDinhController.text),
      lyDoKhoKhan: _lyDoKhoKhanController.text.trim().isEmpty
          ? null
          : _lyDoKhoKhanController.text.trim(),
      lyDoLyHon: _boMeLyHon ? _lyDoLyHonController.text.trim() : null,
    );

    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _hoanCanhGiaDinhController.text = data.hoanCanhGiaDinh;
      _songVoiAiController.text = data.songVoiAi;
      _laConThuMayController.text = data.laConThuMay.toString();

      _moTaKhoKhanController.text = data.moTaKhoKhan ?? '';
      _thuNhapGiaDinhController.text = data.thuNhapGiaDinh?.toString() ?? '';
      _lyDoKhoKhanController.text = data.lyDoKhoKhan ?? '';
      _lyDoLyHonController.text = data.lyDoLyHon ?? '';

      _laConNgoaiThu = data.laConNgoaiThu;
      _boMeDangKyKetHon = data.boMeDangKyKetHon;
      _laConNgoaiHon = data.laConNgoaiHon;
      _boMeLyHon = data.boMeLyHon;
    }

    // Thêm Listeners cho Controllers
    _hoanCanhGiaDinhController.addListener(_updateModel);
    _moTaKhoKhanController.addListener(_updateModel);
    _thuNhapGiaDinhController.addListener(_updateModel);
    _lyDoKhoKhanController.addListener(_updateModel);
    _songVoiAiController.addListener(_updateModel);
    _lyDoLyHonController.addListener(_updateModel);
    _laConThuMayController.addListener(_updateModel);
  }

  @override
  void dispose() {
    _hoanCanhGiaDinhController.dispose();
    _moTaKhoKhanController.dispose();
    _thuNhapGiaDinhController.dispose();
    _lyDoKhoKhanController.dispose();
    _songVoiAiController.dispose();
    _lyDoLyHonController.dispose();
    _laConThuMayController.dispose();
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
        // --- Hoàn cảnh gia đình ---
        TextFormField(
          controller: _hoanCanhGiaDinhController,
          decoration: const InputDecoration(
              labelText:
                  'Hoàn Cảnh Gia Đình (Ví dụ: Bình thường, Khó khăn, Đặc biệt khó khăn)'),
        ),
        TextFormField(
          controller: _thuNhapGiaDinhController,
          decoration:
              const InputDecoration(labelText: 'Thu Nhập Gia Đình (VND/năm)'),
          keyboardType: TextInputType.number,
        ),
        TextFormField(
          controller: _moTaKhoKhanController,
          decoration: const InputDecoration(
              labelText: 'Mô tả chi tiết khó khăn (Nếu có)'),
        ),
        TextFormField(
          controller: _lyDoKhoKhanController,
          decoration: const InputDecoration(labelText: 'Lý Do Khó Khăn'),
        ),

        const Divider(height: 30),

        // --- Thông tin chung ---
        TextFormField(
          controller: _songVoiAiController,
          decoration:
              const InputDecoration(labelText: 'Hiện đang sống với ai?'),
        ),
        TextFormField(
          controller: _laConThuMayController,
          decoration: const InputDecoration(
              labelText: 'Là con thứ mấy trong gia đình?'),
          keyboardType: TextInputType.number,
        ),

        const Divider(height: 30),

        // --- Tình trạng cha mẹ/con cái ---
        CheckboxListTile(
          title: const Text('Bố mẹ có Đăng ký Kết hôn?'),
          value: _boMeDangKyKetHon,
          onChanged: (v) =>
              _onCheckboxChanged(v, (val) => _boMeDangKyKetHon = val),
        ),
        CheckboxListTile(
          title: const Text('Là con ngoài giá thú (Sinh trước hôn nhân)?'),
          value: _laConNgoaiThu,
          onChanged: (v) =>
              _onCheckboxChanged(v, (val) => _laConNgoaiThu = val),
        ),
        CheckboxListTile(
          title: const Text('Là con ngoại hôn (Bố/mẹ có gia đình khác)?'),
          value: _laConNgoaiHon,
          onChanged: (v) =>
              _onCheckboxChanged(v, (val) => _laConNgoaiHon = val),
        ),

        const Divider(height: 30),

        // --- Ly hôn ---
        CheckboxListTile(
          title: const Text('Bố mẹ đã Ly hôn?'),
          value: _boMeLyHon,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _boMeLyHon = val),
        ),
        if (_boMeLyHon)
          TextFormField(
            controller: _lyDoLyHonController,
            decoration: const InputDecoration(labelText: 'Lý do Ly hôn'),
          ),
      ],
    );
  }
}
