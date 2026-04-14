import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerField extends StatelessWidget {
  final String label;
  final Uint8List? currentImageBytes;
  final ValueChanged<Uint8List?> onImageSelected;

  ImagePickerField({
    super.key,
    required this.label,
    this.currentImageBytes,
    required this.onImageSelected,
  });

  // Khởi tạo ImagePicker
  final ImagePicker _picker = ImagePicker();

  // Hàm hiển thị hộp thoại chọn nguồn ảnh
  void _showImageSourceDialog(BuildContext context) {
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
              if (currentImageBytes != null && currentImageBytes!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.delete_forever, color: Colors.red),
                  title: const Text('Xóa ảnh',
                      style: TextStyle(color: Colors.red)),
                  onTap: () {
                    Navigator.pop(context);
                    onImageSelected(null); // Xóa ảnh hiện tại
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // Hàm chọn ảnh chính
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 600, // Tối ưu hóa kích thước
        maxHeight: 600,
        imageQuality: 70, // Giảm chất lượng để giảm kích thước file
      );

      if (pickedFile != null) {
        final Uint8List bytes = await pickedFile.readAsBytes();
        onImageSelected(bytes);
      } else {
        // Người dùng hủy bỏ việc chọn ảnh
        onImageSelected(null);
      }
    } catch (e) {
      // Xử lý lỗi nếu có (ví dụ: thiếu quyền)
      print("Lỗi chọn ảnh: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showImageSourceDialog(context),
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: currentImageBytes != null && currentImageBytes!.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      currentImageBytes!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.error_outline, size: 50),
                    ),
                  )
                : const Icon(
                    Icons.camera_alt,
                    size: 50,
                    color: Colors.grey,
                  ),
          ),
        ),
      ],
    );
  }
}
