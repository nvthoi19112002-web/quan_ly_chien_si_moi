// lib/features/habits/presentation/widgets/thoi_quen_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/08_thong_tin_thoi_quen_model.dart';

class ThongTinThoiQuenFormWidget extends StatefulWidget {
  final ThongTinThoiQuenModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(ThongTinThoiQuenModel) onDataChanged;

  const ThongTinThoiQuenFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<ThongTinThoiQuenFormWidget> createState() =>
      _ThongTinThoiQuenFormWidgetState();
}

class _ThongTinThoiQuenFormWidgetState
    extends State<ThongTinThoiQuenFormWidget> {
  // Controllers cho các trường mô tả String
  final _moTaRuouController = TextEditingController();
  final _moTaThuocController = TextEditingController();
  final _moTaGameController = TextEditingController();
  final _moTaNhuomTocController = TextEditingController();
  final _moTaNoNanController = TextEditingController();

  // Trạng thái cho các Checkbox (Boolean)
  bool _nghienRuou = false;
  bool _nghienThuoc = false;
  bool _nghienGame = false;
  bool _coNhuomToc = false;
  bool _coNoNan = false;

  // Hàm tạo ra hoặc cập nhật Model
  void _updateModel() {
    final updatedModel = ThongTinThoiQuenModel(
      widget.initialData?.id ?? ObjectId(),
      _nghienRuou,
      _nghienThuoc,
      _nghienGame,
      _coNhuomToc,
      _coNoNan,
      moTaRuou: _nghienRuou ? _moTaRuouController.text.trim() : null,
      moTaThuoc: _nghienThuoc ? _moTaThuocController.text.trim() : null,
      moTaGame: _nghienGame ? _moTaGameController.text.trim() : null,
      moTaNhuomToc: _coNhuomToc ? _moTaNhuomTocController.text.trim() : null,
      moTaNoNan: _coNoNan ? _moTaNoNanController.text.trim() : null,
    );

    // Gửi Model mới/cập nhật lên cho CanBoDetailPage
    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _nghienRuou = data.nghienRuou;
      _nghienThuoc = data.nghienThuoc;
      _nghienGame = data.nghienGame;
      _coNhuomToc = data.coNhuomToc;
      _coNoNan = data.coNoNan;

      _moTaRuouController.text = data.moTaRuou ?? '';
      _moTaThuocController.text = data.moTaThuoc ?? '';
      _moTaGameController.text = data.moTaGame ?? '';
      _moTaNhuomTocController.text = data.moTaNhuomToc ?? '';
      _moTaNoNanController.text = data.moTaNoNan ?? '';
    }

    // Thêm Listeners cho Controllers
    _moTaRuouController.addListener(_updateModel);
    _moTaThuocController.addListener(_updateModel);
    _moTaGameController.addListener(_updateModel);
    _moTaNhuomTocController.addListener(_updateModel);
    _moTaNoNanController.addListener(_updateModel);
  }

  @override
  void dispose() {
    _moTaRuouController.dispose();
    _moTaThuocController.dispose();
    _moTaGameController.dispose();
    _moTaNhuomTocController.dispose();
    _moTaNoNanController.dispose();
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
        // Rượu Bia
        CheckboxListTile(
          title: const Text('Nghiện rượu/bia?'),
          value: _nghienRuou,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _nghienRuou = val),
        ),
        if (_nghienRuou)
          TextFormField(
            controller: _moTaRuouController,
            decoration: const InputDecoration(
                labelText: 'Mức độ (Ví dụ: 1-2 lần/tuần)'),
          ),

        // Thuốc Lá
        CheckboxListTile(
          title: const Text('Nghiện thuốc lá/hút thuốc?'),
          value: _nghienThuoc,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _nghienThuoc = val),
        ),
        if (_nghienThuoc)
          TextFormField(
            controller: _moTaThuocController,
            decoration:
                const InputDecoration(labelText: 'Mức độ (Ví dụ: 1 gói/ngày)'),
          ),

        // Game
        CheckboxListTile(
          title: const Text('Nghiện game?'),
          value: _nghienGame,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _nghienGame = val),
        ),
        if (_nghienGame)
          TextFormField(
            controller: _moTaGameController,
            decoration: const InputDecoration(
                labelText: 'Mức độ (Ví dụ: 4 tiếng/ngày)'),
          ),

        const Divider(height: 30),

        // Nhuộm Tóc
        CheckboxListTile(
          title: const Text('Có nhuộm tóc?'),
          value: _coNhuomToc,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _coNhuomToc = val),
        ),
        if (_coNhuomToc)
          TextFormField(
            controller: _moTaNhuomTocController,
            decoration: const InputDecoration(
                labelText: 'Mô tả (Màu, thời gian nhuộm cuối)'),
          ),

        // Nợ Nần
        CheckboxListTile(
          title: const Text('Có nợ nần/vay mượn?'),
          value: _coNoNan,
          onChanged: (v) => _onCheckboxChanged(v, (val) => _coNoNan = val),
        ),
        if (_coNoNan)
          TextFormField(
            controller: _moTaNoNanController,
            decoration:
                const InputDecoration(labelText: 'Mô tả chi tiết khoản nợ'),
          ),
      ],
    );
  }
}
