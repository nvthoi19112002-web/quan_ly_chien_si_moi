// lib/features/special_history/presentation/widgets/lich_su_gia_dinh_dac_biet_form_widget.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;
import 'package:realm/realm.dart';

import '../../../../data/models/15_lich_su_gia_dinh_dac_biet_model.dart';
import '../../application/can_bo_detail_form_notifier.dart';

class LichSuGiaDinhDacBietFormWidget extends StatefulWidget {
  const LichSuGiaDinhDacBietFormWidget({super.key});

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
  final _benhDiTruyenController = TextEditingController();
  final _benhNguoiThanController = TextEditingController();
  final _thoiGianBenhController = TextEditingController();

  // Biến cục bộ cho các trường Boolean
  bool _conNguyQuan = false;
  bool _conThuongBenhBinh = false;
  bool _conLietSi = false;
  bool _chauMeVNAH = false;
  bool _conCanBoDangVien = false;
  bool _nguoiThanQuanDoi = false;

  LichSuGiaDinhDacBietModel? _initialData;

  @override
  void initState() {
    super.initState();
    // Thêm listeners cho các controller
    _addListenerToControllers();
  }

  // Khởi tạo trạng thái và listeners
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialData == null) {
      final notifier =
          pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);
      _initialData = notifier.lichSuGiaDinhDacBiet;

      if (_initialData != null) {
        // Khởi tạo giá trị từ dữ liệu Realm
        _conNguyQuan = _initialData!.conNguyQuan;
        _conThuongBenhBinh = _initialData!.conThuongBenhBinh;
        _conLietSi = _initialData!.conLietSi;
        _chauMeVNAH = _initialData!.chauMeVNAH;
        _conCanBoDangVien = _initialData!.conCanBoDangVien;
        _nguoiThanQuanDoi = _initialData!.nguoiThanQuanDoi;

        _moTaNguyQuanController.text = _initialData!.moTaNguyQuan ?? '';
        _moTaThuongBenhBinhController.text =
            _initialData!.moTaThuongBenhBinh ?? '';
        _moTaLietSiController.text = _initialData!.moTaLietSi ?? '';
        _moTaMeVNAHController.text = _initialData!.moTaMeVNAH ?? '';
        _thongTinCanBoController.text = _initialData!.thongTinCanBo ?? '';
        _moTaNguoiThanQuanDoiController.text =
            _initialData!.moTaNguoiThanQuanDoi ?? '';
        _benhDiTruyenController.text = _initialData!.benhDiTruyenGiaDinh ?? '';
        _benhNguoiThanController.text =
            _initialData!.benhNguoiThanDangMac ?? '';
        _thoiGianBenhController.text =
            _initialData!.thoiGianBenhNguoiThan ?? '';
      }
    }
  }

  void _addListenerToControllers() {
    _moTaNguyQuanController.addListener(_updateModel);
    _moTaThuongBenhBinhController.addListener(_updateModel);
    _moTaLietSiController.addListener(_updateModel);
    _moTaMeVNAHController.addListener(_updateModel);
    _thongTinCanBoController.addListener(_updateModel);
    _moTaNguoiThanQuanDoiController.addListener(_updateModel);
    _benhDiTruyenController.addListener(_updateModel);
    _benhNguoiThanController.addListener(_updateModel);
    _thoiGianBenhController.addListener(_updateModel);
  }

  // Hàm tạo Model và cập nhật Notifier
  void _updateModel() {
    // Hàm này được gọi khi text hoặc checkbox thay đổi
    final updatedModel = LichSuGiaDinhDacBietModel(
      _initialData?.id ?? ObjectId(), // Giữ ID hoặc tạo mới
      _conNguyQuan,
      _conThuongBenhBinh,
      _conLietSi,
      _chauMeVNAH,
      _conCanBoDangVien,
      _nguoiThanQuanDoi,
      moTaNguyQuan: _conNguyQuan ? _moTaNguyQuanController.text : null,
      moTaThuongBenhBinh:
          _conThuongBenhBinh ? _moTaThuongBenhBinhController.text : null,
      moTaLietSi: _conLietSi ? _moTaLietSiController.text : null,
      moTaMeVNAH: _chauMeVNAH ? _moTaMeVNAHController.text : null,
      thongTinCanBo: _conCanBoDangVien ? _thongTinCanBoController.text : null,
      moTaNguoiThanQuanDoi:
          _nguoiThanQuanDoi ? _moTaNguoiThanQuanDoiController.text : null,

      benhDiTruyenGiaDinh: _benhDiTruyenController.text.isNotEmpty
          ? _benhDiTruyenController.text
          : null,
      benhNguoiThanDangMac: _benhNguoiThanController.text.isNotEmpty
          ? _benhNguoiThanController.text
          : null,
      thoiGianBenhNguoiThan: _thoiGianBenhController.text.isNotEmpty
          ? _thoiGianBenhController.text
          : null,
    );

    // Cập nhật Notifier
    pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false)
        .lichSuGiaDinhDacBiet = updatedModel;
  }

  // Helper function để tạo Checkbox và TextField đi kèm
  Widget _buildCheckboxGroup({
    required String title,
    required bool value,
    required Function(bool) onChanged,
    required TextEditingController controller,
    required String hintText,
  }) {
    return Column(
      children: [
        CheckboxListTile(
          title:
              Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          value: value,
          onChanged: (newValue) => onChanged(newValue ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
        ),
        if (value)
          Padding(
            padding: const EdgeInsets.only(left: 16.0, bottom: 16.0),
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                labelText: hintText,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
              maxLines: null,
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _moTaNguyQuanController.dispose();
    _moTaThuongBenhBinhController.dispose();
    _moTaLietSiController.dispose();
    _moTaMeVNAHController.dispose();
    _thongTinCanBoController.dispose();
    _moTaNguoiThanQuanDoiController.dispose();
    _benhDiTruyenController.dispose();
    _benhNguoiThanController.dispose();
    _thoiGianBenhController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('1. Chính Sách Xã Hội',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Divider(),

        // Con Ngụy quân/Ngụy quyền
        _buildCheckboxGroup(
          title: 'Con Ngụy quân/Ngụy quyền',
          value: _conNguyQuan,
          onChanged: (newValue) {
            setState(() => _conNguyQuan = newValue);
            _updateModel();
          },
          controller: _moTaNguyQuanController,
          hintText: 'Mô tả chi tiết Ngụy quân/Ngụy quyền',
        ),

        // Con Thương/Bệnh binh
        _buildCheckboxGroup(
          title: 'Con Thương/Bệnh binh',
          value: _conThuongBenhBinh,
          onChanged: (newValue) {
            setState(() => _conThuongBenhBinh = newValue);
            _updateModel();
          },
          controller: _moTaThuongBenhBinhController,
          hintText: 'Mô tả chi tiết Thương/Bệnh binh',
        ),

        // Con Liệt sĩ
        _buildCheckboxGroup(
          title: 'Con Liệt sĩ',
          value: _conLietSi,
          onChanged: (newValue) {
            setState(() => _conLietSi = newValue);
            _updateModel();
          },
          controller: _moTaLietSiController,
          hintText: 'Mô tả chi tiết Liệt sĩ',
        ),

        // Cháu Mẹ Việt Nam Anh Hùng
        _buildCheckboxGroup(
          title: 'Cháu Mẹ Việt Nam Anh Hùng',
          value: _chauMeVNAH,
          onChanged: (newValue) {
            setState(() => _chauMeVNAH = newValue);
            _updateModel();
          },
          controller: _moTaMeVNAHController,
          hintText: 'Mô tả chi tiết Mẹ VNAH (Quan hệ, tên)',
        ),

        const SizedBox(height: 20),
        const Text('2. Nguồn Gốc & Quan Hệ Công Tác',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Divider(),

        // Con chiến sĩ/Đảng viên
        _buildCheckboxGroup(
          title: 'Con chiến sĩ/Đảng viên',
          value: _conCanBoDangVien,
          onChanged: (newValue) {
            setState(() => _conCanBoDangVien = newValue);
            _updateModel();
          },
          controller: _thongTinCanBoController,
          hintText: 'Họ tên, Quan hệ của chiến sĩ/đảng viên',
        ),

        // Người thân Quân đội/Công an
        _buildCheckboxGroup(
          title: 'Có người thân trong Quân đội/Công an',
          value: _nguoiThanQuanDoi,
          onChanged: (newValue) {
            setState(() => _nguoiThanQuanDoi = newValue);
            _updateModel();
          },
          controller: _moTaNguoiThanQuanDoiController,
          hintText: 'Mô tả người thân (Họ tên, Đơn vị, Quan hệ)',
        ),

        const SizedBox(height: 20),
        const Text('3. Thông Tin Bệnh Tật Gia Đình',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const Divider(),

        // Bệnh Di truyền Gia đình
        TextFormField(
          controller: _benhDiTruyenController,
          decoration: const InputDecoration(
              labelText: 'Bệnh di truyền trong gia đình (Nếu có)',
              border: OutlineInputBorder()),
          maxLines: null,
          minLines: 1,
          keyboardType: TextInputType.multiline,
        ),
        const SizedBox(height: 16),

        // Bệnh Người thân đang mắc
        TextFormField(
          controller: _benhNguoiThanController,
          decoration: const InputDecoration(
              labelText: 'Bệnh người thân đang mắc (Họ tên, Bệnh)',
              border: OutlineInputBorder()),
          maxLines: null,
          minLines: 1,
          keyboardType: TextInputType.multiline,
        ),
        const SizedBox(height: 16),

        // Thời gian bệnh người thân
        TextFormField(
          controller: _thoiGianBenhController,
          decoration: const InputDecoration(
              labelText: 'Thời gian phát hiện/mắc bệnh',
              border: OutlineInputBorder()),
        ),
      ],
    );
  }
}
