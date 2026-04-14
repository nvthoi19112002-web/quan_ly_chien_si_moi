// lib/features/education/presentation/widgets/thong_tin_hoc_van_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/07_thong_tin_hoc_van_model.dart';

class ThongTinHocVanItemForm extends StatefulWidget {
  final ThongTinHocVanModel? initialData;

  const ThongTinHocVanItemForm({this.initialData, super.key});

  @override
  State<ThongTinHocVanItemForm> createState() => _ThongTinHocVanItemFormState();
}

class _ThongTinHocVanItemFormState extends State<ThongTinHocVanItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _tenTruongController = TextEditingController();
  final _chuyenNganhController = TextEditingController();
  final _thoiGianBaoLuuController = TextEditingController();

  bool _coBaoLuu = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _tenTruongController.text = data.tenTruong ?? '';
      _chuyenNganhController.text = data.chuyenNganh ?? '';
      _thoiGianBaoLuuController.text = data.thoiGianBaoLuu ?? '';
      _coBaoLuu = data.coBaoLuu;
    }
  }

  @override
  void dispose() {
    _tenTruongController.dispose();
    _chuyenNganhController.dispose();
    _thoiGianBaoLuuController.dispose();
    super.dispose();
  }

  ThongTinHocVanModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    return ThongTinHocVanModel(
      id,
      _coBaoLuu,
      tenTruong: _tenTruongController.text.trim().isEmpty
          ? null
          : _tenTruongController.text.trim(),
      chuyenNganh: _chuyenNganhController.text.trim().isEmpty
          ? null
          : _chuyenNganhController.text.trim(),
      thoiGianBaoLuu:
          (_coBaoLuu && _thoiGianBaoLuuController.text.trim().isNotEmpty)
              ? _thoiGianBaoLuuController.text.trim()
              : null,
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
              controller: _tenTruongController,
              decoration:
                  const InputDecoration(labelText: 'Tên Trường/Cơ Sở Đào Tạo'),
            ),
            TextFormField(
              controller: _chuyenNganhController,
              decoration:
                  const InputDecoration(labelText: 'Chuyên Ngành/Ngành Học'),
            ),
            CheckboxListTile(
              title: const Text('Có Bảo Lưu/Ngừng Học?'),
              value: _coBaoLuu,
              onChanged: (bool? newValue) {
                setState(() {
                  _coBaoLuu = newValue!;
                });
              },
            ),
            if (_coBaoLuu)
              TextFormField(
                controller: _thoiGianBaoLuuController,
                decoration: const InputDecoration(
                    labelText: 'Thời Gian Bảo Lưu (Ví dụ: 6 tháng)'),
                validator: (v) => _coBaoLuu && v!.isEmpty
                    ? 'Vui lòng nhập thời gian bảo lưu.'
                    : null,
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
