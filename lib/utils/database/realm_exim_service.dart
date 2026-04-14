import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:realm/realm.dart';
import 'package:path/path.dart' as p;

import '../../data/models/01_can_bo_model.dart';

// Giả định bạn có một hàm tiện ích để hiển thị SnackBar, hoặc bạn phải truyền BuildContext vào
void _showSnackBar(BuildContext context, String message,
    {Color color = Colors.black}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 3)),
  );
}

class RealmExportImportService {
  final Configuration _realmConfig;
  final BuildContext _context;

  // Khởi tạo Service với Configuration và Context để hiển thị thông báo
  RealmExportImportService(this._realmConfig, this._context);

  // --- 1. CHỨC NĂNG XUẤT DATABASE ---
  Future<void> exportDatabase() async {
    // 1. Lấy đường dẫn file Realm hiện tại
    final String sourcePath = _realmConfig.path;

    // 2. Chọn thư mục đích để lưu
    final String? destinationDir = await FilePicker.platform.getDirectoryPath(
      dialogTitle: 'Chọn thư mục lưu file Realm Database',
    );

    if (destinationDir == null) {
      _showSnackBar(_context, 'Đã hủy chọn thư mục.', color: Colors.grey);
      return;
    }

    try {
      // 3. Tạo đường dẫn file đích (ví dụ: canbo_backup_20251108T150000.realm)
      final String timestamp = DateTime.now()
          .toIso8601String()
          .substring(0, 19)
          .replaceAll(RegExp(r'[^0-9]'), '');
      final String fileName = 'canbo_backup_$timestamp.realm';
      final String destinationPath = p.join(destinationDir, fileName);

      // 4. Sao chép file
      final File sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        throw Exception("File Realm nguồn không tồn tại.");
      }

      await sourceFile.copy(destinationPath);

      _showSnackBar(
          _context, 'Xuất file DB thành công! Đã lưu tại: $destinationPath',
          color: Colors.green);
    } catch (e) {
      _showSnackBar(_context, 'Lỗi khi xuất file Realm: $e', color: Colors.red);
    }
  }

  // Thêm hàm này vào class RealmExportImportService

  Future<void> importDatabaseWithMerge() async {
    final Realm primaryRealm =
        Realm(_realmConfig); // Realm Chính (đang hoạt động)

    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['realm'],
      allowMultiple: false,
      dialogTitle: 'Chọn file Realm Database để nhập',
    );

    if (result == null || result.files.isEmpty) {
      _showSnackBar(_context, 'Đã hủy chọn file.', color: Colors.grey);
      return;
    }

    final String sourceFilePath = result.files.first.path!;

    // Yêu cầu xác nhận (vì đây vẫn là thao tác quan trọng)
    final bool? confirm = await _showMergeConfirmationDialog(_context);
    if (confirm != true) return;

    final secondaryConfig = Configuration.local(
      _realmConfig.schemaObjects.toList(), // Phải dùng cùng schema
      path: sourceFilePath,
      isReadOnly: true, // Rất quan trọng: Chỉ đọc file bên ngoài
    );

    try {
      final Realm secondaryRealm = Realm(secondaryConfig); // Mở Realm Tạm thời

      int importedCount = 0;
      int updatedCount = 0;

      // 2. Bắt đầu giao dịch ghi (Write Transaction) trên Realm Chính
      primaryRealm.write(() {
        // Lấy tất cả CanBoModels từ Realm Tạm thời
        final allCanBoInImportFile = secondaryRealm.all<CanBoModel>();

        for (var importedCanBo in allCanBoInImportFile) {
          // Sử dụng Realm.add() với update: true
          // Realm sẽ tự động kiểm tra Primary Key (nếu có)
          // - Nếu ID tồn tại, nó cập nhật.
          // - Nếu ID không tồn tại, nó tạo mới.

          // Để làm việc này, CanBoModel BẮT BUỘC phải có khóa chính (@PrimaryKey)
          primaryRealm.add(importedCanBo, update: true);

          // Tăng bộ đếm thủ công (cần logic chi tiết hơn để phân biệt Create/Update)
          // Hiện tại, chúng ta chỉ đếm số lần chèn/cập nhật
          importedCount++;
        }
      });

      // 3. Đóng Realm Tạm thời
      secondaryRealm.close();

      // 4. Thông báo
      _showSnackBar(_context,
          'Gộp DB thành công! Đã xử lý $importedCount mục (Tạo mới/Cập nhật).',
          color: Colors.green);

      // Cần làm mới UI (ví dụ: ref.invalidate(canBoListProvider);)
    } catch (e) {
      _showSnackBar(_context, 'Lỗi khi gộp file Realm: $e', color: Colors.red);
    }
  }

// Dialog xác nhận gộp
  Future<bool?> _showMergeConfirmationDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận Gộp Dữ liệu (Merge)'),
        content: const Text(
            'Thao tác này sẽ GỘP dữ liệu mới vào DB hiện tại. Dữ liệu cũ có cùng mã ID sẽ bị cập nhật.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hủy')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Xác nhận Gộp',
                  style: TextStyle(color: Colors.orange))),
        ],
      ),
    );
  }
}
