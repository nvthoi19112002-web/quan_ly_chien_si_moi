// lib/features/special_history/presentation/widgets/lich_su_dac_biet_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/15_lich_su_gia_dinh_dac_biet_model.dart';

class LichSuGiaDinhDacBietFormWidget extends StatefulWidget {
  final LichSuGiaDinhDacBietModel? initialData;
  // Callback để truyền dữ liệu form đã cập nhật lên CanBoDetailPage
  final Function(LichSuGiaDinhDacBietModel) onDataChanged;

  const LichSuGiaDinhDacBietFormWidget({
    this.initialData,
    required this.onDataChanged,
    super.key,
  });

  @override
  State<LichSuGiaDinhDacBietFormWidget> createState() =>
      _LichSuGiaDinhDacBietFormWidgetState();
}

class _LichSuGiaDinhDacBietFormWidgetState
    extends State<LichSuGiaDinhDacBietFormWidget> {
  // Controllers cho các trường String
  final _moTaNguyQuanController = TextEditingController();
  final _moTaThuongBenhBinhController = TextEditingController();
  final _moTaLietSiController = TextEditingController();
  final _moTaMeVNAHController = TextEditingController();
  final _thongTinCanBoController = TextEditingController();
  final _moTaNguoiThanQuanDoiController = TextEditingController();
  final _benhDiTruyenGiaDinhController = TextEditingController();
  final _benhNguoiThanDangMacController = TextEditingController();
  final _thoiGianBenhNguoiThanController = TextEditingController();

  // Trạng thái cho các Checkbox
  bool _conNguyQuan = false;
  bool _conThuongBenhBinh = false;
  bool _conLietSi = false;
  bool _chauMeVNAH = false;
  bool _conCanBoDangVien = false;
  bool _nguoiThanQuanDoi = false;

  // Hàm tạo ra hoặc cập nhật Model
  void _updateModel() {
    final updatedModel = LichSuGiaDinhDacBietModel(
      widget.initialData?.id ?? ObjectId(),
      _conNguyQuan,
      _conThuongBenhBinh,
      _conLietSi,
      _chauMeVNAH,
      _conCanBoDangVien,
      _nguoiThanQuanDoi,
      moTaNguyQuan: _conNguyQuan ? _moTaNguyQuanController.text.trim() : null,
      moTaThuongBenhBinh:
          _conThuongBenhBinh ? _moTaThuongBenhBinhController.text.trim() : null,
      moTaLietSi: _conLietSi ? _moTaLietSiController.text.trim() : null,
      moTaMeVNAH: _chauMeVNAH ? _moTaMeVNAHController.text.trim() : null,
      thongTinCanBo:
          _conCanBoDangVien ? _thongTinCanBoController.text.trim() : null,
      moTaNguoiThanQuanDoi: _nguoiThanQuanDoi
          ? _moTaNguoiThanQuanDoiController.text.trim()
          : null,
      benhDiTruyenGiaDinh: _benhDiTruyenGiaDinhController.text.trim().isEmpty
          ? null
          : _benhDiTruyenGiaDinhController.text.trim(),
      benhNguoiThanDangMac: _benhNguoiThanDangMacController.text.trim().isEmpty
          ? null
          : _benhNguoiThanDangMacController.text.trim(),
      thoiGianBenhNguoiThan:
          _thoiGianBenhNguoiThanController.text.trim().isEmpty
              ? null
              : _thoiGianBenhNguoiThanController.text.trim(),
    );

    widget.onDataChanged(updatedModel);
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _conNguyQuan = data.conNguyQuan;
      _conThuongBenhBinh = data.conThuongBenhBinh;
      _conLietSi = data.conLietSi;
      _chauMeVNAH = data.chauMeVNAH;
      _conCanBoDangVien = data.conCanBoDangVien;
      _nguoiThanQuanDoi = data.nguoiThanQuanDoi;

      _moTaNguyQuanController.text = data.moTaNguyQuan ?? '';
      _moTaThuongBenhBinhController.text = data.moTaThuongBenhBinh ?? '';
      _moTaLietSiController.text = data.moTaLietSi ?? '';
      _moTaMeVNAHController.text = data.moTaMeVNAH ?? '';
      _thongTinCanBoController.text = data.thongTinCanBo ?? '';
      _moTaNguoiThanQuanDoiController.text = data.moTaNguoiThanQuanDoi ?? '';
      _benhDiTruyenGiaDinhController.text = data.benhDiTruyenGiaDinh ?? '';
      _benhNguoiThanDangMacController.text = data.benhNguoiThanDangMac ?? '';
      _thoiGianBenhNguoiThanController.text = data.thoiGianBenhNguoiThan ?? '';
    }

    // Thêm Listeners cho Controllers
    [
      _moTaNguyQuanController,
      _moTaThuongBenhBinhController,
      _moTaLietSiController,
      _moTaMeVNAHController,
      _thongTinCanBoController,
      _moTaNguoiThanQuanDoiController,
      _benhDiTruyenGiaDinhController,
      _benhNguoiThanDangMacController,
      _thoiGianBenhNguoiThanController
    ].forEach((controller) => controller.addListener(_updateModel));

    if (widget.initialData == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateModel());
    }
  }

  @override
  void dispose() {
    _moTaNguyQuanController.dispose();
    _moTaThuongBenhBinhController.dispose();
    _moTaLietSiController.dispose();
    _moTaMeVNAHController.dispose();
    _thongTinCanBoController.dispose();
    _moTaNguoiThanQuanDoiController.dispose();
    _benhDiTruyenGiaDinhController.dispose();
    _benhNguoiThanDangMacController.dispose();
    _thoiGianBenhNguoiThanController.dispose();
    super.dispose();
  }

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Chính sách xã hội ---
          const Text('Thông tin về Chính sách Xã hội',
              style: TextStyle(fontWeight: FontWeight.bold)),
          CheckboxListTile(
            title: const Text('Con Ngụy quân/Ngụy quyền?'),
            value: _conNguyQuan,
            onChanged: (v) =>
                _onCheckboxChanged(v, (val) => _conNguyQuan = val),
          ),
          if (_conNguyQuan)
            TextFormField(
              controller: _moTaNguyQuanController,
              decoration: const InputDecoration(
                  labelText: 'Mô tả chi tiết Ngụy quân/Ngụy quyền'),
            ),

          CheckboxListTile(
            title: const Text('Con Thương binh/Bệnh binh?'),
            value: _conThuongBenhBinh,
            onChanged: (v) =>
                _onCheckboxChanged(v, (val) => _conThuongBenhBinh = val),
          ),
          if (_conThuongBenhBinh)
            TextFormField(
              controller: _moTaThuongBenhBinhController,
              decoration: const InputDecoration(
                  labelText: 'Mô tả chi tiết Thương binh/Bệnh binh'),
            ),

          CheckboxListTile(
            title: const Text('Con Liệt sĩ?'),
            value: _conLietSi,
            onChanged: (v) => _onCheckboxChanged(v, (val) => _conLietSi = val),
          ),
          if (_conLietSi)
            TextFormField(
              controller: _moTaLietSiController,
              decoration:
                  const InputDecoration(labelText: 'Mô tả chi tiết Liệt sĩ'),
            ),

          CheckboxListTile(
            title: const Text('Cháu Mẹ Việt Nam Anh Hùng?'),
            value: _chauMeVNAH,
            onChanged: (v) => _onCheckboxChanged(v, (val) => _chauMeVNAH = val),
          ),
          if (_chauMeVNAH)
            TextFormField(
              controller: _moTaMeVNAHController,
              decoration: const InputDecoration(
                  labelText: 'Mô tả chi tiết Mẹ Việt Nam Anh Hùng'),
            ),

          const Divider(height: 30),

          // --- Nguồn gốc/Quan hệ công tác ---
          const Text('Thông tin về Nguồn gốc/Quan hệ công tác',
              style: TextStyle(fontWeight: FontWeight.bold)),
          CheckboxListTile(
            title: const Text('Là con chiến sĩ/Đảng viên?'),
            value: _conCanBoDangVien,
            onChanged: (v) =>
                _onCheckboxChanged(v, (val) => _conCanBoDangVien = val),
          ),
          if (_conCanBoDangVien)
            TextFormField(
              controller: _thongTinCanBoController,
              decoration: const InputDecoration(
                  labelText: 'Thông tin chiến sĩ/Đảng viên (Họ tên, Quan hệ)'),
            ),

          CheckboxListTile(
            title: const Text('Có người thân trong Quân đội/Công an?'),
            value: _nguoiThanQuanDoi,
            onChanged: (v) =>
                _onCheckboxChanged(v, (val) => _nguoiThanQuanDoi = val),
          ),
          if (_nguoiThanQuanDoi)
            TextFormField(
              controller: _moTaNguoiThanQuanDoiController,
              decoration: const InputDecoration(
                  labelText:
                      'Mô tả chi tiết người thân trong quân đội/công an'),
            ),

          const Divider(height: 30),

          // --- Thông tin về bệnh tật ---
          const Text('Thông tin Bệnh tật trong Gia đình',
              style: TextStyle(fontWeight: FontWeight.bold)),
          TextFormField(
            controller: _benhDiTruyenGiaDinhController,
            decoration: const InputDecoration(
                labelText: 'Bệnh Di truyền trong Gia đình (Nếu có)'),
          ),
          TextFormField(
            controller: _benhNguoiThanDangMacController,
            decoration: const InputDecoration(
                labelText: 'Bệnh người thân đang mắc (Họ tên, bệnh)'),
          ),
          TextFormField(
            controller: _thoiGianBenhNguoiThanController,
            decoration: const InputDecoration(
                labelText: 'Thời gian phát hiện/mắc bệnh'),
          ),
        ],
      ),
    );
  }
}
