// lib/features/tattoos/presentation/widgets/hinh_xam_item_form.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/10_thong_tin_hinh_xam_model.dart';

class HinhXamItemForm extends StatefulWidget {
  final ThongTinHinhXamModel? initialData; // Dùng cho chế độ Sửa

  const HinhXamItemForm({this.initialData, super.key});

  @override
  State<HinhXamItemForm> createState() => _HinhXamItemFormState();
}

class _HinhXamItemFormState extends State<HinhXamItemForm> {
  final _formKey = GlobalKey<FormState>();
  final _noiDungXamController = TextEditingController();
  final _kichThuocController = TextEditingController();
  final _viTriController = TextEditingController();
  final _yNghiaController = TextEditingController();
  final _lyDoXamController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _noiDungXamController.text = data.noiDungXam;
      _kichThuocController.text = data.kichThuoc;
      _viTriController.text = data.viTri;
      _yNghiaController.text = data.yNghia;
      _lyDoXamController.text = data.lyDoXam;
    }
  }

  @override
  void dispose() {
    _noiDungXamController.dispose();
    _kichThuocController.dispose();
    _viTriController.dispose();
    _yNghiaController.dispose();
    _lyDoXamController.dispose();
    super.dispose();
  }

  ThongTinHinhXamModel _buildModel() {
    final id = widget.initialData?.id ?? ObjectId();

    return ThongTinHinhXamModel(
      id,
      _noiDungXamController.text.trim(),
      _kichThuocController.text.trim(),
      _viTriController.text.trim(),
      _yNghiaController.text.trim(),
      _lyDoXamController.text.trim(),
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
              controller: _noiDungXamController,
              decoration: const InputDecoration(labelText: 'Nội Dung Hình Xăm'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập nội dung.' : null,
            ),
            TextFormField(
              controller: _viTriController,
              decoration: const InputDecoration(labelText: 'Vị Trí'),
              validator: (v) => v!.isEmpty ? 'Vui lòng nhập vị trí.' : null,
            ),
            TextFormField(
              controller: _kichThuocController,
              decoration: const InputDecoration(labelText: 'Kích Thước'),
            ),
            TextFormField(
              controller: _yNghiaController,
              decoration: const InputDecoration(labelText: 'Ý Nghĩa'),
            ),
            TextFormField(
              controller: _lyDoXamController,
              decoration: const InputDecoration(labelText: 'Lý Do Xăm'),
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
