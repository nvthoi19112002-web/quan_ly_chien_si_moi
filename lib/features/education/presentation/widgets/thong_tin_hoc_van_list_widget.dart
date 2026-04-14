// lib/features/education_info/presentation/widgets/thong_tin_hoc_van_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/07_thong_tin_hoc_van_model.dart';

class ThongTinHocVanFormWidget extends StatefulWidget {
  final ThongTinHocVanModel? initialData;
  final Function(ThongTinHocVanModel) onDataChanged;

  const ThongTinHocVanFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<ThongTinHocVanFormWidget> createState() =>
      _ThongTinHocVanFormWidgetState();
}

class _ThongTinHocVanFormWidgetState extends State<ThongTinHocVanFormWidget> {
  // Controllers cho các trường String
  final TextEditingController _tenTruongController = TextEditingController();
  final TextEditingController _chuyenNganhController = TextEditingController();
  final TextEditingController _thoiGianBaoLuuController =
      TextEditingController();

  // State cho trường bool
  bool _coBaoLuu = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      // Khởi tạo Controllers và State từ dữ liệu Realm
      _tenTruongController.text = widget.initialData!.tenTruong ?? '';
      _chuyenNganhController.text = widget.initialData!.chuyenNganh ?? '';
      // Trường coBaoLuu trong Model là non-nullable bool, mặc định false
      _coBaoLuu = widget.initialData!.coBaoLuu;
      _thoiGianBaoLuuController.text = widget.initialData!.thoiGianBaoLuu ?? '';
    }

    // Thêm Listeners để gọi _updateModel mỗi khi text thay đổi
    _tenTruongController.addListener(_updateModel);
    _chuyenNganhController.addListener(_updateModel);
    _thoiGianBaoLuuController.addListener(_updateModel);
  }

  void _updateModel() {
    // 1. Nếu coBaoLuu là false, đảm bảo thoiGianBaoLuu là null
    final String? thoiGianBaoLuu = _coBaoLuu
        ? _thoiGianBaoLuuController.text.isNotEmpty
            ? _thoiGianBaoLuuController.text
            : null
        : null;

    final updatedModel = ThongTinHocVanModel(
      // Giữ ID nếu có, nếu không tạo ObjectId mới
      widget.initialData?.id ?? ObjectId(),
      _coBaoLuu,
      tenTruong: _tenTruongController.text.isNotEmpty
          ? _tenTruongController.text
          : null,
      chuyenNganh: _chuyenNganhController.text.isNotEmpty
          ? _chuyenNganhController.text
          : null,
      thoiGianBaoLuu: thoiGianBaoLuu,
    );
    // Trả về đối tượng Model đã cập nhật cho Notifier
    widget.onDataChanged(updatedModel);
  }

  @override
  void dispose() {
    // Gỡ bỏ listeners và dispose controllers
    _tenTruongController.removeListener(_updateModel);
    _chuyenNganhController.removeListener(_updateModel);
    _thoiGianBaoLuuController.removeListener(_updateModel);
    _tenTruongController.dispose();
    _chuyenNganhController.dispose();
    _thoiGianBaoLuuController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          TextFormField(
            controller: _tenTruongController,
            decoration: const InputDecoration(
              labelText: 'Tên Trường',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _chuyenNganhController,
            decoration: const InputDecoration(
              labelText: 'Chuyên ngành',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),

          // Widget Checkbox cho coBaoLuu
          CheckboxListTile(
            title: const Text('Có bảo lưu không?'),
            value: _coBaoLuu,
            onChanged: (bool? newValue) {
              setState(() {
                _coBaoLuu = newValue ?? false;
                // Nếu chuyển từ true sang false, clear trường thời gian bảo lưu
                if (!_coBaoLuu) {
                  _thoiGianBaoLuuController.clear();
                }
                _updateModel(); // Cập nhật Model sau khi state thay đổi
              });
            },
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),

          // Trường nhập thời gian bảo lưu (Chỉ hiển thị nếu _coBaoLuu là true)
          if (_coBaoLuu)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: TextFormField(
                controller: _thoiGianBaoLuuController,
                decoration: const InputDecoration(
                  labelText: 'Thời gian bảo lưu (Chi tiết)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
