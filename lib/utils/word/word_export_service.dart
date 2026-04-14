// lib/features/report/application/export_service.dart

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:file_saver/file_saver.dart';
import 'package:excel/excel.dart';

import '../../../../data/models/01_can_bo_model.dart';
import '../../features/report/application/report_excel_generator.dart';
import '../report_constants.dart';

class ExportService {
  Future<bool> generateExcelReport({
    required ReportType reportType,
    required List<CanBoModel> filteredCanBoList,
  }) async {
    try {
      // 1. LẤY NỘI DUNG TỪ HÀM ĐƯỢC CHIA TÁCH (Bước quan trọng nhất)
      final ReportContent content =
          getContentForReport(reportType, filteredCanBoList);

      final Excel excel = Excel.createExcel();
      final sheetTitle = reportType.title;
      final Sheet sheet = excel[sheetTitle];

      // --- KHỐI ĐỊNH NGHĨA STYLES (GIỮ NGUYÊN) ---
      final CellStyle titleStyle = CellStyle(
        bold: true,
        fontSize: 14,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
      );
      final CellStyle headerStyle = CellStyle(
        bold: true,
        horizontalAlign: HorizontalAlign.Center,
        verticalAlign: VerticalAlign.Center,
        fontSize: 14,
        leftBorder: Border(borderStyle: BorderStyle.Medium),
        topBorder: Border(borderStyle: BorderStyle.Medium),
        rightBorder: Border(borderStyle: BorderStyle.Medium),
        bottomBorder: Border(borderStyle: BorderStyle.Medium),
      );
      final dataStyleThinBorder = CellStyle(
        verticalAlign: VerticalAlign.Center,
        leftBorder: Border(borderStyle: BorderStyle.Thin),
        topBorder: Border(borderStyle: BorderStyle.Thin),
        rightBorder: Border(borderStyle: BorderStyle.Thin),
        bottomBorder: Border(borderStyle: BorderStyle.Thin),
      );
      // ------------------------------------

      // 2. CHUẨN BỊ TIÊU ĐỀ BÁO CÁO VÀ NGÀY THÁNG (GIỮ NGUYÊN)
      sheet.merge(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
          CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: 0));
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .value = TextCellValue(reportType.title.toUpperCase());
      sheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
          .cellStyle = titleStyle;

      sheet.merge(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 1),
          CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: 1));
      final dateCell =
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 1));
      dateCell.value = TextCellValue(
          'Ngày báo cáo: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}');
      dateCell.cellStyle = CellStyle(
        horizontalAlign: HorizontalAlign.Right,
      );

      // 3. ĐỊNH NGHĨA HEADER (SỬ DỤNG DỮ LIỆU TỪ CONTENT MỚI)
      final List<TextCellValue> headerCells = content.header
          .map((text) => TextCellValue(text.toUpperCase()))
          .toList();
      sheet.insertRowIterables(headerCells, 2);

      // Áp dụng style và chiều rộng cho Header (Logic giữ nguyên)
      for (int i = 0; i < headerCells.length; i++) {
        final cell =
            sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
        cell.cellStyle = headerStyle;

        // Đặt chiều rộng cột mặc định/cố định (bạn có thể cải tiến logic này)
        if (i == 0) {
          sheet.setColumnWidth(i, 6.0); // TT
        } else if (i == 1) {
          sheet.setColumnWidth(i, 25.0); // Họ và tên
        } else if (i == 2) {
          sheet.setColumnWidth(i, 35.0); // Địa chỉ/Đơn vị
        } else {
          sheet.setColumnWidth(i, 15.0); // Cột còn lại
        }
      }

      // 4. THÊM DỮ LIỆU chiến sĩ (SỬ DỤNG DỮ LIỆU TỪ CONTENT MỚI)
      int currentRow = 3;

      for (final rowData in content.rows) {
        sheet.insertRowIterables(rowData, currentRow);

        // Áp dụng style cho từng ô
        for (int j = 0; j < rowData.length; j++) {
          final cell = sheet.cell(
              CellIndex.indexByColumnRow(columnIndex: j, rowIndex: currentRow));
          cell.cellStyle = dataStyleThinBorder;

          // Căn chỉnh: TT căn giữa, còn lại căn trái
          if (j == 0) {
            cell.cellStyle = dataStyleThinBorder.copyWith(
                horizontalAlignVal: HorizontalAlign.Center);
          } else {
            cell.cellStyle = dataStyleThinBorder.copyWith(
                horizontalAlignVal: HorizontalAlign.Left);
          }
        }
        currentRow++;
      }

      // 5. LƯU FILE (GIỮ NGUYÊN)
      final List<int>? excelData = excel.save();

      if (excelData != null) {
        final dateSuffix = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
        final safeTitle = reportType.title.replaceAll(RegExp(r'[^\w]'), '_');
        final fileName = '${safeTitle}_$dateSuffix.xlsx';

        await FileSaver.instance.saveFile(
          name: fileName,
          bytes: Uint8List.fromList(excelData),
          fileExtension: 'xlsx',
          mimeType: MimeType.microsoftExcel,
        );
        if (kDebugMode) {
          print('Xuất báo cáo Excel thành công: $fileName');
        }
        return true;
      } else {
        throw Exception('Không thể tạo dữ liệu Excel.');
      }
    } catch (e, stack) {
      if (kDebugMode) {
        print('Lỗi khi xuất báo cáo Excel: $e');
        print('Stack Trace: $stack');
      }
      return false;
    }
  }
}
