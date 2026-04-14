import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;
import 'package:intl/intl.dart';

import '../../../../common/widgets/custom_input_field.dart';
import '../../application/can_bo_detail_form_notifier.dart';

// Lưu ý: Đổi tên widget sang ThongTinBoSungForm nếu bạn muốn theo cấu trúc của ThongTinCoBanForm
class ThongTinBoSungTab extends StatefulWidget {
  const ThongTinBoSungTab({super.key});

  @override
  State<ThongTinBoSungTab> createState() => _ThongTinBoSungTabState();
}

class _ThongTinBoSungTabState extends State<ThongTinBoSungTab> {
  // Controllers cho các trường String (Mô tả nguyện vọng, Họ tên người yêu, SĐT)
  final _moTaNguyenVongController = TextEditingController();
  final _hoTenNguoiYeuController = TextEditingController();
  final _sdtNguoiYeuController = TextEditingController();

  // Biến state để lưu trạng thái Checkbox (Boolean)
  bool? _phucVuLauDai;
  bool? _coNguoiYeu;
  bool? _thamGiaBangNhom;
  bool? _laQuanNhanTaoNguon;

  late CanBoDetailFormNotifier _notifier;
  bool _isNotifierInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // 1. Listeners cho các trường nhập liệu để cập nhật Notifier
      _moTaNguyenVongController.addListener(_updateMoTaNguyenVong);
      _hoTenNguoiYeuController.addListener(_updateHoTenNguoiYeu);
      _sdtNguoiYeuController.addListener(_updateSdtNguoiYeu);
    });
  }

  // Helpers để gọi hàm cập nhật trong Notifier (tránh gọi quá nhiều trong addListener)
  void _updateMoTaNguyenVong() {
    // Chỉ cập nhật nếu `phucVuLauDai` là true
    if (_notifier.thongTinBoSung?.phucVuLauDai == true) {
      _notifier.updatePhucVuLauDai(true, moTa: _moTaNguyenVongController.text);
    }
  }

  void _updateHoTenNguoiYeu() {
    // Chỉ cập nhật nếu `coNguoiYeu` là true
    if (_notifier.thongTinBoSung?.coNguoiYeu == true) {
      _notifier.updateNguoiYeu(hoTen: _hoTenNguoiYeuController.text);
    }
  }

  void _updateSdtNguoiYeu() {
    if (_notifier.thongTinBoSung?.coNguoiYeu == true) {
      _notifier.updateNguoiYeu(sdt: _sdtNguoiYeuController.text);
    }
  }

  // ⭐️ HÀM MỚI: CẬP NHẬT TẤT CẢ CONTROLLERS VÀ BOOLEANS TỪ NOTIFIER ⭐️
  void _updateFieldsFromNotifier() {
    final ttbs = _notifier.thongTinBoSung;

    // Cập nhật Controllers (Chỉ khi giá trị khác nhau)
    if (_moTaNguyenVongController.text != (ttbs?.moTaNguyenVongLauDai ?? '')) {
      _moTaNguyenVongController.text = ttbs?.moTaNguyenVongLauDai ?? '';
    }
    if (_hoTenNguoiYeuController.text != (ttbs?.nguoiYeu?.hoTen ?? '')) {
      _hoTenNguoiYeuController.text = ttbs?.nguoiYeu?.hoTen ?? '';
    }
    if (_sdtNguoiYeuController.text != (ttbs?.nguoiYeu?.soDienThoai ?? '')) {
      _sdtNguoiYeuController.text = ttbs?.nguoiYeu?.soDienThoai ?? '';
    }

    // Cập nhật các biến State (Boolean)
    setState(() {
      _phucVuLauDai = ttbs?.phucVuLauDai;
      _coNguoiYeu = ttbs?.coNguoiYeu;
      _thamGiaBangNhom = ttbs?.thamGiaBangNhomToiPham;
      _laQuanNhanTaoNguon = ttbs?.laQuanNhanTaoNguonDiaPhuong;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isNotifierInitialized) {
      _notifier =
          pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);

      // Khởi tạo giá trị ban đầu và thiết lập listener
      _updateFieldsFromNotifier();
      _notifier.addListener(_updateFieldsFromNotifier);

      _isNotifierInitialized = true;
    }
  }

  @override
  void dispose() {
    if (_isNotifierInitialized) {
      _notifier.removeListener(_updateFieldsFromNotifier);
    }
    _moTaNguyenVongController.dispose();
    _hoTenNguoiYeuController.dispose();
    _sdtNguoiYeuController.dispose();
    super.dispose();
  }

  // Hàm hiển thị DatePicker (Lấy từ ThongTinCoBanForm)
  Future<void> _selectDate({
    required BuildContext context,
    required DateTime? initialDate,
    required Function(DateTime?) setter,
    DateTime? lastDate,
  }) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: lastDate ?? DateTime.now(),
    );
    if (pickedDate != null) {
      setter(pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ⭐️ SỬ DỤNG pv.Consumer CHO PHẦN UI CẦN LẮNG NGHE ĐỂ CẬP NHẬT ⭐️
    // Consumer này sẽ rebuild khi có bất kỳ thay đổi nào trong Notifier
    // (ví dụ: thay đổi ngày sinh người yêu)
    return pv.Consumer<CanBoDetailFormNotifier>(
      builder: (context, notifier, child) {
        final notifierNoListen =
            pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);
        final ttbs = notifier.thongTinBoSung;
        final nguoiYeu = ttbs?.nguoiYeu;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text('THÔNG TIN BỔ SUNG',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const Divider(),

              // ==========================================================
              // 1. PHỤC VỤ LÂU DÀI
              // ==========================================================
              CheckboxListTile(
                title: const Text('Tình nguyện phục vụ lâu dài không?'),
                value: _phucVuLauDai ?? false,
                onChanged: (val) {
                  // Cập nhật State và Notifier
                  setState(() => _phucVuLauDai = val);
                  notifierNoListen.updatePhucVuLauDai(val,
                      moTa: _moTaNguyenVongController.text);
                },
              ),
              if (_phucVuLauDai == true)
                CustomInputField(
                  controller: _moTaNguyenVongController,
                  decoration: const InputDecoration(
                      labelText: 'Mô tả nguyện vọng đó (Chi tiết)'),
                  // Cập nhật Notifier đã được xử lý trong listener
                ),
              const Divider(),

              // ==========================================================
              // 2. NGƯỜI YÊU
              // ==========================================================
              CheckboxListTile(
                title: const Text('Có người yêu chưa?'),
                value: _coNguoiYeu ?? false,
                onChanged: (val) {
                  setState(() => _coNguoiYeu = val);
                  notifierNoListen.updateCoNguoiYeu(val);
                },
              ),
              if (_coNguoiYeu == true)
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Column(
                    children: [
                      CustomInputField(
                        controller: _hoTenNguoiYeuController,
                        decoration: const InputDecoration(
                            labelText: 'Họ tên người yêu'),
                      ),
                      _buildDateListTile(
                        context,
                        title: 'Ngày sinh người yêu',
                        date: nguoiYeu?.ngaySinh,
                        setter: (date) =>
                            notifierNoListen.updateNguoiYeu(ngaySinh: date),
                        lastDate: DateTime.now(),
                      ),
                      CustomInputField(
                        controller: _sdtNguoiYeuController,
                        decoration: const InputDecoration(
                            labelText: 'Số điện thoại người yêu'),
                      ),
                    ],
                  ),
                ),
              const Divider(),

              // ==========================================================
              // 3. THAM GIA BĂNG NHÓM TỘI PHẠM
              // ==========================================================
              CheckboxListTile(
                title: const Text('Có tham gia băng nhóm tội phạm?'),
                value: _thamGiaBangNhom ?? false,
                onChanged: (val) {
                  setState(() => _thamGiaBangNhom = val);
                  notifierNoListen.updateThamGiaBangNhom(val);
                },
              ),
              const Divider(),

              // ==========================================================
              // 4. QUÂN NHÂN TẠO NGUỒN ĐỊA PHƯƠNG
              // ==========================================================
              CheckboxListTile(
                title: const Text('Là quân nhân tạo nguồn địa phương?'),
                value: _laQuanNhanTaoNguon ?? false,
                onChanged: (val) {
                  setState(() => _laQuanNhanTaoNguon = val);
                  notifierNoListen.updateLaQuanNhanTaoNguon(val);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Widget helper cho DatePicker (Giữ nguyên)
  Widget _buildDateListTile(
    BuildContext context, {
    required String title,
    required DateTime? date,
    required Function(DateTime?) setter,
    DateTime? lastDate,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            date != null ? DateFormat('dd/MM/yyyy').format(date) : 'Chọn ngày',
          ),
          const Icon(Icons.calendar_today, size: 18),
        ],
      ),
      onTap: () => _selectDate(
        context: context,
        initialDate: date,
        setter: setter,
        lastDate: lastDate,
      ),
    );
  }
}
