import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;
import 'package:intl/intl.dart';

import '../../../can_bo_management/application/can_bo_detail_form_notifier.dart';
import '../../../can_bo_management/presentation/widgets/image_picker_field.dart';

// Đổi tên thành Form Widget để phù hợp với Tab Container
class ThongTinCccdForm extends StatefulWidget {
  const ThongTinCccdForm({super.key});

  @override
  State<ThongTinCccdForm> createState() => _ThongTinCccdFormState();
}

class _ThongTinCccdFormState extends State<ThongTinCccdForm> {
  // Controllers cho các trường Primitive
  final _soCccdController = TextEditingController();
  final _noiCapController = TextEditingController();

  late CanBoDetailFormNotifier _notifier;
  bool _isUpdatingCccd = false;
  bool _isUpdatingNoiCap = false;

  @override
  void initState() {
    super.initState();

    // Dùng addPostFrameCallback để đảm bảo context đã sẵn sàng
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Lấy Notifier
      _notifier =
          pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);

      // Thêm Listeners để cập nhật Notifier ngay lập tức
      _soCccdController.addListener(_onSoCccdChanged);
      _noiCapController.addListener(_onNoiCapChanged);
    });
  }

  void _onSoCccdChanged() {
    if (!_isUpdatingCccd) {
      _notifier.updateCccdField(soCCCD: _soCccdController.text);
    }
  }

  void _onNoiCapChanged() {
    if (!_isUpdatingNoiCap) {
      _notifier.updateCccdField(noiCap: _noiCapController.text);
    }
  }

  @override
  void dispose() {
    _soCccdController.removeListener(_onSoCccdChanged);
    _noiCapController.removeListener(_onNoiCapChanged);
    _soCccdController.dispose();
    _noiCapController.dispose();
    super.dispose();
  }

  void _updateControllerFromNotifier(
      TextEditingController controller, String? newValue, bool isCccdField) {
    final bool isUpdatingFlag =
        isCccdField ? _isUpdatingCccd : _isUpdatingNoiCap;

    // Chỉ cập nhật nếu giá trị mới khác với giá trị hiện tại VÀ không phải do chính nó gây ra
    if (controller.text != (newValue ?? '') && !isUpdatingFlag) {
      // Đặt cờ để ngăn Listener (onSoCccdChanged/onNoiCapChanged) gọi lại Notifier
      if (isCccdField) {
        _isUpdatingCccd = true;
      } else {
        _isUpdatingNoiCap = true;
      }

      // Cập nhật Controller
      final newText = newValue ?? '';
      controller.text = newText;

      // Đặt con trỏ về cuối (tránh gián đoạn gõ)
      controller.selection = TextSelection.fromPosition(
        TextPosition(offset: newText.length),
      );

      // Xóa cờ
      if (isCccdField) {
        _isUpdatingCccd = false;
      } else {
        _isUpdatingNoiCap = false;
      }
    }
  }

  // Hàm hiển thị DatePicker
  Future<void> _selectDate({
    required BuildContext context,
    required DateTime? initialDate,
    required Function(DateTime) onDateSelected, // Callback
  }) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100), // Cho phép chọn Hạn sử dụng trong tương lai
    );
    if (pickedDate != null) {
      onDateSelected(pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch Notifier để lắng nghe thay đổi của các giá trị phức tạp (Date, Image)
    final notifier = pv.Provider.of<CanBoDetailFormNotifier>(context);
    final cccdModel = notifier.cccd; // Dùng cccdModel non-null

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('THÔNG TIN CĂN CƯỚC CÔNG DÂN',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),

          // ==========================================================
          // 1. TRƯỜNG TEXT (Sử dụng Consumer để đồng bộ hóa)
          // ==========================================================
          pv.Consumer<CanBoDetailFormNotifier>(
            builder: (context, consumerNotifier, child) {
              final consumerCccd = consumerNotifier.cccd;

              // ⭐️ LOGIC ĐỒNG BỘ HÓA TỪ CCCD QUÉT ⭐️
              _updateControllerFromNotifier(
                  _soCccdController, consumerCccd?.soCCCD, true);
              _updateControllerFromNotifier(
                  _noiCapController, consumerCccd?.noiCap, false);

              return Column(
                children: [
                  TextFormField(
                    controller: _soCccdController,
                    decoration: const InputDecoration(labelText: 'Số CCCD'),
                    keyboardType: TextInputType.number,
                  ),
                  TextFormField(
                    controller: _noiCapController,
                    decoration: const InputDecoration(labelText: 'Nơi Cấp'),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 16),
          const Divider(),

          // ==========================================================
          // 2. TRƯỜNG DATE (Ngày Cấp & Hạn Sử Dụng - Giữ nguyên logic)
          // ==========================================================

          // Ngày Cấp
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Ngày Cấp'),
            trailing: Text(
              cccdModel?.ngayCap != null
                  ? DateFormat('dd/MM/yyyy')
                      .format(cccdModel?.ngayCap ?? DateTime.now())
                  : 'Chọn ngày',
            ),
            onTap: () => _selectDate(
              context: context,
              initialDate: cccdModel?.ngayCap,
              onDateSelected: (date) => notifier.updateCccdField(ngayCap: date),
            ),
          ),

          // Hạn Sử Dụng
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Hạn Sử Dụng'),
            trailing: Text(
              cccdModel?.hanSuDung != null
                  ? DateFormat('dd/MM/yyyy').format(cccdModel?.hanSuDung ??
                      DateTime.now().add(const Duration(days: 365)))
                  : 'Chọn ngày',
            ),
            onTap: () => _selectDate(
              context: context,
              initialDate: cccdModel?.hanSuDung,
              onDateSelected: (date) =>
                  notifier.updateCccdField(hanSuDung: date),
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),

          // ==========================================================
          // 3. TRƯỜNG ẢNH (ImagePickerField - Giữ nguyên logic)
          // ==========================================================

          // Ảnh Mặt Trước
          ImagePickerField(
            label: 'Ảnh Mặt Trước',
            currentImageBytes: cccdModel?.anhMatTruoc.toList() ?? [],
            onImageSelected: (imageBytes) {
              notifier.updateCccdField(anhMatTruoc: imageBytes);
            },
          ),

          const SizedBox(height: 16),

          // Ảnh Mặt Sau
          ImagePickerField(
            label: 'Ảnh Mặt Sau',
            currentImageBytes: cccdModel?.anhMatSau.toList() ?? [],
            onImageSelected: (imageBytes) {
              notifier.updateCccdField(anhMatSau: imageBytes);
            },
          ),
        ],
      ),
    );
  }
}
