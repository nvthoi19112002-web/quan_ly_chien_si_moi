import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;
import 'package:intl/intl.dart';
import '../../../../common/widgets/quick_autofill_text_field.dart';
import '../../../../utils/enums/cap_bac_enum.dart';
import '../../../../utils/enums/chuc_vu_enum.dart';
import '../../../../utils/enums/cnqs_enum.dart';
import '../../../../utils/enums/dan_toc.dart';
import '../../../../utils/enums/ton_giao.dart';
import '../../../../utils/enums/trinh_do_van_hoa_enum.dart';
import '../../../can_bo_management/application/can_bo_detail_form_notifier.dart';
import '../../../can_bo_management/presentation/widgets/image_picker_field.dart';

class ThongTinCoBanForm extends StatefulWidget {
  const ThongTinCoBanForm({super.key});

  @override
  State<ThongTinCoBanForm> createState() => _ThongTinCoBanFormState();
}

class _ThongTinCoBanFormState extends State<ThongTinCoBanForm> {
  // Controllers cho các trường Primitive
  final _hoTenController = TextEditingController();
  final _maSoController = TextEditingController();
  final _sdtController = TextEditingController();
  final _emailController = TextEditingController();
  final _gioiTinhController = TextEditingController();

  // THÔNG TIN BỔ SUNG
  final _capUyController = TextEditingController();

  // BIẾN STATE MỚI CHO ENUM (SẼ CẬP NHẬT KHI NOTIFIER THAY ĐỔI)
  CapBac? _selectedCapBac;
  ChucVu? _selectedChucVu;
  Cnqs? _selectedCnqs;
  TrinhDoVanHoa? _trinhDoVanHoa;
  TonGiaoVietNam? _selectedTonGiao;
  DanTocVietNam? _selecteDanToc;

  late CanBoDetailFormNotifier _notifier;
  bool _isNotifierInitialized =
      false; // Cờ để kiểm soát việc thiết lập listener

  @override
  void initState() {
    super.initState();
    // Khởi tạo listeners cho Controllers để cập nhật Notifier
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _hoTenController
          .addListener(() => _notifier.hoTen = _hoTenController.text);
      _maSoController
          .addListener(() => _notifier.canBoCode = _maSoController.text);
      _sdtController
          .addListener(() => _notifier.soDienThoai = _sdtController.text);
      _emailController
          .addListener(() => _notifier.email = _emailController.text);
      _gioiTinhController
          .addListener(() => _notifier.gioiTinh = _gioiTinhController.text);
      _capUyController
          .addListener(() => _notifier.capUy = _capUyController.text);
    });
  }

  // ⭐️ HÀM MỚI: CẬP NHẬT TẤT CẢ CONTROLLERS VÀ ENUMS TỪ NOTIFIER ⭐️
  void _updateFieldsFromNotifier() {
    // Chỉ cập nhật nếu có sự khác biệt để tránh vòng lặp setState/notifyListeners
    if (_hoTenController.text != _notifier.hoTen) {
      _hoTenController.text = _notifier.hoTen ?? '';
    }
    if (_maSoController.text != _notifier.canBoCode) {
      _maSoController.text = _notifier.canBoCode ?? '';
    }
    if (_sdtController.text != _notifier.soDienThoai) {
      _sdtController.text = _notifier.soDienThoai ?? '';
    }
    if (_emailController.text != _notifier.email) {
      _emailController.text = _notifier.email ?? '';
    }
    if (_gioiTinhController.text != _notifier.gioiTinh) {
      _gioiTinhController.text = _notifier.gioiTinh ?? '';
    }
    if (_capUyController.text != _notifier.capUy) {
      _capUyController.text = _notifier.capUy ?? '';
    }

    // Cập nhật các biến Enum/State
    setState(() {
      _selectedCapBac = _notifier.capBac.toCapBac();
      _selectedChucVu = _notifier.chucVu.toChucVu();
      _selectedCnqs = _notifier.cnqs.toCnqs();
      _trinhDoVanHoa = _notifier.trinhDoVanHoa.toTrinhDoVanHoa();
      _selecteDanToc = _notifier.danToc.toDanTocVietNam();
      _selectedTonGiao = _notifier.tonGiao.toTonGiaoVietNam();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Khởi tạo Notifier và thiết lập listener lần đầu tiên
    if (!_isNotifierInitialized) {
      _notifier =
          pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);

      // Khởi tạo giá trị ban đầu (trước khi listener được thêm)
      _updateFieldsFromNotifier();

      // ⭐️ Lắng nghe sự thay đổi của Notifier (khi CCCD được quét) ⭐️
      _notifier.addListener(_updateFieldsFromNotifier);

      _isNotifierInitialized = true;
    }
  }

  @override
  void dispose() {
    // Xóa listener trước khi dispose
    if (_isNotifierInitialized) {
      _notifier.removeListener(_updateFieldsFromNotifier);
    }
    // Dispose tất cả Controllers
    _hoTenController.dispose();
    _maSoController.dispose();
    _sdtController.dispose();
    _emailController.dispose();
    _gioiTinhController.dispose();
    _capUyController.dispose();
    super.dispose();
  }

  // Hàm hiển thị DatePicker (Giữ nguyên)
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
    // Chúng ta vẫn cần lắng nghe ở đây để các trường Checkbox/DatePicker cập nhật
    return pv.Consumer<CanBoDetailFormNotifier>(
      builder: (context, notifier, child) {
        final notifierNoListen =
            pv.Provider.of<CanBoDetailFormNotifier>(context, listen: false);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================================
            // 1. ẢNH CHÂN DUNG & THÔNG TIN CƠ BẢN
            // ==========================================================
            Center(
              child: ImagePickerField(
                label: 'Ảnh Chân Dung',
                currentImageBytes: notifier.anhChanDung,
                onImageSelected: (imageBytes) {
                  // Logic cập nhật trạng thái (notifierNoListen.anhChanDung = ...)
                  // Chắc chắn rằng 'notifierNoListen' là instance của class chứa dữ liệu.
                  notifierNoListen.anhChanDung = imageBytes ??
                      Uint8List(0); // Chuyển null thành rỗng nếu hủy
                },
              ),
            ),
            const SizedBox(height: 16),
            const Text('THÔNG TIN CƠ BẢN',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),

            // Các TextFormField bây giờ được cập nhật bởi listener trong didChangeDependencies
            QuickAutofillTextField(
              controller: _hoTenController,
              suggestionKey: 'ho_ten',
              labelText: 'Họ tên',
            ),
            QuickAutofillTextField(
              controller: _gioiTinhController,
              suggestionKey: 'gioi_tinh',
              labelText: 'Giới tính',
            ),
            QuickAutofillTextField(
              controller: _emailController,
              suggestionKey: 'email',
              labelText: 'Email',
              keyboardType: TextInputType.emailAddress,
            ),
            QuickAutofillTextField(
              controller: _sdtController,
              suggestionKey: 'so_dien_thoai',
              labelText: 'Số điện thoại',
              keyboardType: TextInputType.phone,
            ),

            // Ngày Sinh (Sử dụng DateFormat để hiển thị, và Consumer để rebuild)
            _buildDateListTile(
              context,
              title: 'Ngày Sinh',
              date: notifier.ngaySinh,
              setter: (date) => notifierNoListen.ngaySinh = date,
              lastDate: DateTime.now(),
            ),

            const SizedBox(height: 20),

            // ==========================================================
            // 2. THÔNG TIN BỔ SUNG: Dân tộc, Tôn giáo, Văn hóa
            // ==========================================================
            const Text('THÔNG TIN XÃ HỘI & VĂN HÓA',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),

            // Enum Dropdown sẽ dùng _selected... để hiển thị giá trị hiện tại
            _buildEnumDropdown<DanTocVietNam>(
              label: 'Dân tộc',
              selectedValue: _selecteDanToc,
              values: DanTocVietNam.values,
              onChanged: (newValue) {
                setState(() {
                  _selecteDanToc = newValue;
                  notifierNoListen.danToc = newValue?.value;
                });
              },
            ),
            _buildEnumDropdown<TonGiaoVietNam>(
              label: 'Tôn giáo',
              selectedValue: _selectedTonGiao,
              values: TonGiaoVietNam.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedTonGiao = newValue;
                  notifierNoListen.tonGiao = newValue?.value;
                });
              },
            ),
            _buildEnumDropdown<TrinhDoVanHoa>(
              label: 'Trình độ Văn hóa', // Đã sửa label
              selectedValue: _trinhDoVanHoa,
              values: TrinhDoVanHoa.values,
              onChanged: (newValue) {
                setState(() {
                  _trinhDoVanHoa = newValue;
                  notifierNoListen.trinhDoVanHoa =
                      newValue?.value; // Đã sửa Notifier property
                });
              },
            ),

            const SizedBox(height: 20),

            // ==========================================================
            // 3. THÔNG TIN QUÂN SỰ & CHỨC VỤ
            // ==========================================================
            const Text('QUÂN SỰ & CHỨC VỤ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),

            // --- CẤP BẬC ---
            _buildEnumDropdown<CapBac>(
              label: 'Cấp Bậc',
              selectedValue: _selectedCapBac,
              values: CapBac.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedCapBac = newValue;
                  notifierNoListen.capBac = newValue?.value;
                });
              },
            ),

            // --- CHỨC VỤ ---
            _buildEnumDropdown<ChucVu>(
              label: 'Chức Vụ',
              selectedValue: _selectedChucVu,
              values: ChucVu.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedChucVu = newValue;
                  notifierNoListen.chucVu = newValue?.value;
                });
              },
            ),

            // --- CHUYÊN NGHIỆP QS/CA ---
            _buildEnumDropdown<Cnqs>(
              label: 'Chuyên Nghiệp QS/CA',
              selectedValue: _selectedCnqs,
              values: Cnqs.values,
              onChanged: (newValue) {
                setState(() {
                  _selectedCnqs = newValue;
                  notifierNoListen.cnqs = newValue?.value;
                });
              },
            ),
            _buildDateListTile(context,
                title: 'Ngày Nhập Ngũ',
                date: notifier.ngayNhapNgu,
                setter: (date) => notifierNoListen.ngayNhapNgu = date),
            _buildDateListTile(context,
                title: 'Ngày Xuất Ngũ',
                date: notifier.ngayXuatNgu,
                setter: (date) => notifierNoListen.ngayXuatNgu = date),

            const SizedBox(height: 20),

            // ==========================================================
            // 4. THÔNG TIN CHÍNH TRỊ (ĐẢNG & ĐOÀN)
            // ==========================================================
            const Text('ĐẢNG & ĐOÀN THỂ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),

            // Checkbox Đảng viên
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Là Đảng Viên'),
              value: notifier.laDangVien ?? false,
              onChanged: (bool? value) {
                notifierNoListen.laDangVien = value;
              },
            ),
            // Ngày vào Đảng
            if (notifier.laDangVien == true)
              Column(
                children: [
                  _buildDateListTile(context,
                      title: 'Ngày vào Đảng',
                      date: notifier.ngayVaoDang,
                      setter: (date) => notifierNoListen.ngayVaoDang = date),
                  QuickAutofillTextField(
                    controller: _capUyController,
                    suggestionKey: 'cap_uy',
                    labelText: 'Cấp Ủy',
                  ),
                ],
              ),

            // Checkbox Đoàn viên
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Là Đoàn Viên'),
              value: notifier.laDoanVien ?? false,
              onChanged: (bool? value) {
                notifierNoListen.laDoanVien = value;
              },
            ),
            // Ngày vào Đoàn
            if (notifier.laDoanVien == true)
              _buildDateListTile(context,
                  title: 'Ngày vào Đoàn',
                  date: notifier.ngayVaoDoan,
                  setter: (date) => notifierNoListen.ngayVaoDoan = date),
          ],
        );
      },
    );
  }

  // Widget helper để DRY (Don't Repeat Yourself) code cho DatePicker (Giữ nguyên)
  Widget _buildDateListTile(
    BuildContext context, {
    required String title,
    required DateTime? date,
    required Function(DateTime?) setter,
    DateTime? lastDate,
  }) {
    // Không cần lắng nghe Notifier ở đây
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

  // Widget helper cho Enum Dropdown (Giữ nguyên)
  Widget _buildEnumDropdown<T extends Enum>({
    required String label,
    required T? selectedValue,
    required List<T> values,
    required ValueChanged<T?> onChanged,
  }) {
    // Hàm này giúp truy cập displayName một cách linh hoạt
    String getDisplayName(T enumValue) {
      if (enumValue is CapBac) {
        return (enumValue as CapBac).displayName;
      } else if (enumValue is ChucVu) {
        return (enumValue as ChucVu).displayName;
      } else if (enumValue is Cnqs) {
        return (enumValue as Cnqs).displayName;
      } else if (enumValue is TrinhDoVanHoa) {
        return (enumValue as TrinhDoVanHoa).displayName;
      } else if (enumValue is DanTocVietNam) {
        return (enumValue as DanTocVietNam).displayName;
      } else if (enumValue is TonGiaoVietNam) {
        return (enumValue as TonGiaoVietNam).displayName;
      }
      return enumValue.toString().split('.').last; // Fallback
    }

    return DropdownButtonFormField<T>(
      decoration: InputDecoration(labelText: label),
      value: selectedValue,
      items: values.map((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(getDisplayName(item)),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
