import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ⭐️ MODEL MỚI CHO DỮ LIỆU CẬP NHẬT HÀNG LOẠT ⭐️
// Chỉ giữ lại các trường Chính trị và Quân sự/Công an
class BulkUpdateFields {
  // --- Thông tin Chính trị Mới ---
  bool? newLaDangVien;
  DateTime? newNgayVaoDang;
  String? newCapUy;
  bool? newLaDoanVien;
  DateTime? newNgayVaoDoan;

  // --- Thông tin Quân sự/Công an Mới ---
  String? newCapBac;
  String? newChucVuQSCA;
  String? newCnqs;
  DateTime? newNhapNgu;
  DateTime? newXuatNgu;

  // Hàm kiểm tra xem có bất kỳ thay đổi nào được người dùng nhập vào không
  bool get hasChanges =>
      newLaDangVien != null ||
      newNgayVaoDang != null ||
      newCapUy != null ||
      newLaDoanVien != null ||
      newNgayVaoDoan != null ||
      newCapBac != null ||
      newChucVuQSCA != null ||
      newCnqs != null ||
      newNhapNgu != null ||
      newXuatNgu != null;
}

// --- WIDGET CHÍNH ---

class BulkUpdatePage extends ConsumerStatefulWidget {
  final List<String> canBoIds;

  const BulkUpdatePage({required this.canBoIds, super.key});

  @override
  ConsumerState<BulkUpdatePage> createState() => _BulkUpdatePageState();
}

class _BulkUpdatePageState extends ConsumerState<BulkUpdatePage> {
  final _formKey = GlobalKey<FormState>();
  final BulkUpdateFields _fields = BulkUpdateFields();
  bool _isLoading = false;

  // --- LOGIC CẬP NHẬT HÀNG LOẠT ---
  Future<void> _submitBulkUpdate() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();

    // 1. Kiểm tra xem có trường nào đã được nhập hay chưa
    if (!_fields.hasChanges) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Vui lòng nhập ít nhất một giá trị để cập nhật.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 2. ⭐️ GỌI SERVICE CẬP NHẬT HÀNG LOẠT ⭐️

      // final CanBoService service = ref.read(canBoServiceProvider);
      // await service.updateBulk(widget.canBoIds, _fields);

      await Future.delayed(const Duration(seconds: 1)); // Mô phỏng API call

      // 3. Thông báo và làm mới dữ liệu
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('Đã cập nhật thành công ${widget.canBoIds.length} cán bộ.'),
        ),
      );

      // ref.invalidate(canBoListProvider); // Làm mới provider

      // 4. Quay lại trang danh sách
      if (mounted) {
        Navigator.of(context).pop(true); // Trả về true để xác nhận cập nhật
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi cập nhật hàng loạt: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // --- HÀM HỖ TRỢ CHỌN NGÀY ---
  Widget _buildDateField({
    required String label,
    required DateTime? initialDate,
    required Function(DateTime?) onDateSelected,
  }) {
    return InkWell(
      onTap: () async {
        final DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: initialDate ?? DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
        );
        if (pickedDate != null && pickedDate != initialDate) {
          setState(() {
            onDateSelected(pickedDate);
          });
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(
          initialDate != null
              ? '${initialDate!.day}/${initialDate!.month}/${initialDate!.year}'
              : 'Chọn ngày...',
          style: TextStyle(
            color: initialDate != null ? Colors.black : Colors.grey[600],
          ),
        ),
      ),
    );
  }

  // --- BUILD UI ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cập Nhật Hàng Loạt (${widget.canBoIds.length} Mục)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nhập các trường muốn thay đổi. Các trường để trống sẽ không bị ảnh hưởng.',
                style: TextStyle(
                    color: Colors.grey[600], fontStyle: FontStyle.italic),
              ),
              const Divider(height: 30),

              // --- PHẦN 1: THÔNG TIN CHÍNH TRỊ ---

              const Text('⭐️ Thông tin Chính trị',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const Divider(),

              // Là Đảng viên
              CheckboxListTile(
                title: const Text('Là Đảng viên'),
                value: _fields.newLaDangVien ?? false,
                onChanged: (bool? newValue) {
                  setState(() => _fields.newLaDangVien = newValue);
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),

              // Ngày vào Đảng
              _buildDateField(
                label: 'Ngày vào Đảng mới',
                initialDate: _fields.newNgayVaoDang,
                onDateSelected: (date) => _fields.newNgayVaoDang = date,
              ),
              const SizedBox(height: 16),

              // Cấp ủy
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Cấp ủy mới',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) =>
                    _fields.newCapUy = value?.isNotEmpty == true ? value : null,
              ),
              const SizedBox(height: 30),

              // Là Đoàn viên
              CheckboxListTile(
                title: const Text('Là Đoàn viên'),
                value: _fields.newLaDoanVien ?? false,
                onChanged: (bool? newValue) {
                  setState(() => _fields.newLaDoanVien = newValue);
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),

              // Ngày vào Đoàn
              _buildDateField(
                label: 'Ngày vào Đoàn mới',
                initialDate: _fields.newNgayVaoDoan,
                onDateSelected: (date) => _fields.newNgayVaoDoan = date,
              ),
              const SizedBox(height: 30),

              // --- PHẦN 2: THÔNG TIN QUÂN SỰ/CÔNG AN ---

              const Text('⭐️ Thông tin Quân sự/Công an',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const Divider(),

              // Cấp bậc
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Cấp bậc mới',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _fields.newCapBac =
                    value?.isNotEmpty == true ? value : null,
              ),
              const SizedBox(height: 16),

              // Chức vụ Quân sự/Công an
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Chức vụ Quân sự/Công an mới',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) => _fields.newChucVuQSCA =
                    value?.isNotEmpty == true ? value : null,
              ),
              const SizedBox(height: 16),

              // Chuyên nghiệp Quân sự/Công an (CNQS)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Chuyên nghiệp QSQA mới (CNQS)',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) =>
                    _fields.newCnqs = value?.isNotEmpty == true ? value : null,
              ),
              const SizedBox(height: 16),

              // Ngày nhập ngũ
              _buildDateField(
                label: 'Ngày nhập ngũ mới',
                initialDate: _fields.newNhapNgu,
                onDateSelected: (date) => _fields.newNhapNgu = date,
              ),
              const SizedBox(height: 16),

              // Ngày xuất ngũ
              _buildDateField(
                label: 'Ngày xuất ngũ mới',
                initialDate: _fields.newXuatNgu,
                onDateSelected: (date) => _fields.newXuatNgu = date,
              ),
              const SizedBox(height: 30),

              // --- NÚT XÁC NHẬN ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _submitBulkUpdate,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.send),
                  label: Text(_isLoading
                      ? 'Đang Xử Lý...'
                      : 'Áp Dụng Cập Nhật Cho ${widget.canBoIds.length} Mục'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
