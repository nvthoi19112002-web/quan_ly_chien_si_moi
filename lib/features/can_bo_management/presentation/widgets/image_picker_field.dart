import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Cần import cho PlatformException
import 'package:image_picker/image_picker.dart';

// --- WIDGET CHÍNH ---
class ImagePickerField extends StatefulWidget {
  final String label;
  // Dùng List<int> như yêu cầu, nhưng nên dùng Uint8List cho hiệu năng
  final List<int> currentImageBytes;
  final Function(List<int>?) onImageSelected;

  const ImagePickerField({
    super.key,
    required this.label,
    required this.currentImageBytes,
    required this.onImageSelected,
  });

  @override
  State<ImagePickerField> createState() => _ImagePickerFieldState();
}

class _ImagePickerFieldState extends State<ImagePickerField> {
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker(); // Khởi tạo Picker

  @override
  void initState() {
    super.initState();
    _updateLocalImage(widget.currentImageBytes);
  }

  @override
  void didUpdateWidget(covariant ImagePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Cập nhật lại ảnh cục bộ nếu ảnh truyền vào từ ngoài thay đổi
    if (oldWidget.currentImageBytes != widget.currentImageBytes) {
      _updateLocalImage(widget.currentImageBytes);
    }
  }

  void _updateLocalImage(List<int> bytes) {
    if (bytes.isNotEmpty) {
      // Chuyển List<int> thành Uint8List
      _imageBytes = Uint8List.fromList(bytes);
    } else {
      _imageBytes = null;
    }
  }

  // --- LOGIC CHỌN VÀ CHỤP ẢNH ---
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 600,
        maxHeight: 600,
        imageQuality: 70,
      );

      if (pickedFile != null) {
        final Uint8List bytes = await pickedFile.readAsBytes();

        setState(() {
          _imageBytes = bytes;
        });

        widget.onImageSelected(bytes.toList());
      } else {
        widget.onImageSelected(null);
      }
    } catch (e) {
      // ⭐️ SỬA LỖI: CHỈ SỬ DỤNG PlatformException ⭐️
      String errorMessage = 'Lỗi không xác định khi chọn ảnh.';
      bool showErrorSnackBar = false;

      if (e is PlatformException) {
        showErrorSnackBar = true;

        // Kiểm tra các mã lỗi thường gặp (có thể khác tùy phiên bản image_picker)
        if (e.code == 'camera_access_denied' ||
            e.code == 'photo_access_denied' ||
            e.code == 'permission_denied') {
          errorMessage =
              '❌ Quyền truy cập bị từ chối. Vui lòng cấp quyền Camera/Thư viện trong Cài đặt.';
        } else if (e.code == 'camera_not_available') {
          errorMessage =
              '📷 Thiết bị không có camera hoặc camera không khả dụng.';
        } else {
          errorMessage =
              'Lỗi hệ thống khi mở ${source == ImageSource.camera ? "Camera" : "Thư viện Ảnh"}: ${e.message}';
        }
      } else {
        // Xử lý các loại lỗi khác không phải PlatformException
        errorMessage = 'Lỗi không xác định: Vui lòng thử lại.';
      }

      if (showErrorSnackBar) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }

      print("Lỗi chọn ảnh: $e");
      widget.onImageSelected(null);
    }
  }

  // --- HỘP THOẠI LỰA CHỌN NGUỒN ẢNH ---
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Chọn từ Thư viện'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Chụp ảnh'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              if (_imageBytes != null && _imageBytes!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.delete_forever, color: Colors.red),
                  title: const Text('Xóa ảnh',
                      style: TextStyle(color: Colors.red)),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _imageBytes = null);
                    widget.onImageSelected(null); // Báo về widget cha là đã xóa
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // --- BUILD UI ---
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Center(
          child: GestureDetector(
            // GỌI HỘP THOẠI CHỌN NGUỒN ẢNH
            onTap: _showImageSourceDialog,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey),
              ),
              child: _imageBytes != null && _imageBytes!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        _imageBytes!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    )
                  : const Center(
                      child:
                          Icon(Icons.add_a_photo, size: 40, color: Colors.grey),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
