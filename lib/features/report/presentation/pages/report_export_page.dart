import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;
// Đảm bảo import Notifier và Repository cần thiết để lấy dữ liệu
import '../../../../data/models/01_can_bo_model.dart';
import '../../../../data/repositories/can_bo_repository.dart';
import '../../../../utils/report_constants.dart';
import '../../../../utils/word/word_export_service.dart';
import '../../application/report_filters.dart';

class ReportExportPage extends StatefulWidget {
  const ReportExportPage({super.key});

  @override
  State<ReportExportPage> createState() => _ReportExportPageState();
}

class _ReportExportPageState extends State<ReportExportPage> {
  // Trạng thái: Mẫu báo cáo được chọn
  ReportType? _selectedReportType;
  final ExportService _exportService = ExportService();

  // BIẾN STATE MỚI: Danh sách chiến sĩ đã lọc để xem trước
  List<CanBoModel> _previewList = [];
  bool _isLoading = false; // Trạng thái tải dữ liệu

  @override
  void initState() {
    super.initState();
    _selectedReportType = ReportType.values.first;
    _loadPreview(); // Tải trước danh sách đầu tiên
  }

  void _loadPreview() async {
    if (_selectedReportType == null) {
      setState(() {
        _previewList = [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _previewList = []; // Xóa danh sách cũ
    });

    try {
      // 1. LỌC DỮ LIỆU TỪ HỆ THỐNG
      final filteredList = await _filterCanBoData(_selectedReportType!);

      // 2. CẬP NHẬT UI
      setState(() {
        _previewList = filteredList;
        _isLoading = false;
      });
    } catch (e) {
      if (kDebugMode) {
        print('Lỗi tải dữ liệu xem trước: $e');
      }
      _showSnackbar('Lỗi tải dữ liệu xem trước.', isError: true);
      setState(() {
        _isLoading = false;
      });
    }
  }

  // ==========================================================
  // HÀM XỬ LÝ LỌC DỮ LIỆU VÀ GỌI XUẤT FILE
  // ==========================================================
  void _handleExport() async {
    if (_selectedReportType == null) {
      _showSnackbar('Vui lòng chọn một mẫu báo cáo.');
      return;
    }
    if (_previewList.isEmpty) {
      _showSnackbar('Không có dữ liệu để xuất file.');
      return;
    }
    // TODO: BƯỚC QUAN TRỌNG: Lấy CanBoRepository từ Provider/Riverpod
    // Giả định bạn có một service/repository để lọc dữ liệu
    // final canBoRepo = pv.Provider.of<CanBoRepository>(context, listen: false);

    _showSnackbar('Đang xử lý mẫu ${_selectedReportType}...');

    try {
      // 1. LỌC DỮ LIỆU TỪ HỆ THỐNG (Mô phỏng)
      // *Bạn phải implement hàm này để lấy List<CanBoModel> theo ReportType*
      final filteredList = await _filterCanBoData(_selectedReportType!);

      if (filteredList.isEmpty) {
        _showSnackbar('Không tìm thấy dữ liệu phù hợp để xuất báo cáo.',
            isError: true);
        return;
      }

      // 2. GỌI HÀM XUẤT WORD CHUNG
      await _exportService.generateExcelReport(
        reportType: _selectedReportType!,
        filteredCanBoList: _previewList, // SỬ DỤNG DANH SÁCH ĐÃ LỌC
      );
      _showSnackbar(
          'Xuất file Word thành công! Vui lòng kiểm tra thư mục tải về.');
    } catch (e) {
      if (kDebugMode) {
        print('Export error: $e');
      }
      _showSnackbar('Lỗi xuất báo cáo: ${e.toString()}', isError: true);
    }
  }

  // Hàm mô phỏng lọc dữ liệu
  // THAY THẾ BẰNG LOGIC TRUY CẬP REALM DATABASE CỦA BẠN
  Future<List<CanBoModel>> _filterCanBoData(ReportType type) async {
    // Giả định bạn có một hàm lấy tất cả chiến sĩ
    final canBoRepo = pv.Provider.of<CanBoRepository>(context, listen: false);
    final allCanBo = await canBoRepo.getAllCanBo();

    // Logic Lọc theo Mẫu
    final filteredList = getFilteredCanBoList(type, allCanBo);

    // Mặc định trả về rỗng nếu không có logic lọc
    return filteredList;
  }

  void _showSnackbar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  // ==========================================================
  // WIDGET BUILD
  // ==========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xuất Báo Cáo'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn Mẫu Báo Cáo:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // 1. DROPDOWN CHO 38 MẪU
            DropdownButtonFormField<ReportType>(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Mẫu Báo Cáo',
              ),
              initialValue: _selectedReportType,
              hint: const Text('Vui lòng chọn mẫu báo cáo'),
              isExpanded: true,
              items: ReportType.values.map((ReportType type) {
                return DropdownMenuItem<ReportType>(
                  value: type,
                  child: Text('[${type.name}] ${type.title}'),
                );
              }).toList(),
              onChanged: (ReportType? newValue) {
                setState(() {
                  _selectedReportType = newValue;
                  // KÍCH HOẠT TẢI DỮ LIỆU MỚI KHI MẪU THAY ĐỔI
                  _loadPreview();
                });
              },
            ),

            const SizedBox(height: 30),

            // 2. THÔNG TIN MẪU ĐÃ CHỌN
            if (_selectedReportType != null)
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mẫu: ${_selectedReportType!.title}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 50),
            const Text(
              'Xem Trước Dữ Liệu:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

// HIỂN THỊ TRẠNG THÁI TẢI HOẶC BẢNG DỮ LIỆU
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_previewList.isEmpty)
              const Center(
                  child: Text('Không có chiến sĩ nào khớp với tiêu chí lọc.'))
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  // ⚠️ Cần tùy chỉnh cột header dựa trên ReportType
                  columns: const [
                    DataColumn(label: Text('TT')),
                    DataColumn(label: Text('Họ và Tên')),
                    DataColumn(label: Text('Mã Số')),
                    DataColumn(label: Text('Ngày sinh')),
                  ],
                  rows: _previewList.asMap().entries.map((entry) {
                    int index = entry.key;
                    CanBoModel canBo = entry.value;

                    return DataRow(cells: [
                      DataCell(Text((index + 1).toString())),
                      DataCell(Text(canBo.hoTen)),
                      DataCell(Text(canBo.canBoCode)),
                      DataCell(Text(canBo.ngaySinh.toString())),
                    ]);
                  }).toList(),
                ),
              ),

            const SizedBox(height: 50),
            // 3. NÚT XUẤT BÁO CÁO
            Center(
              child: ElevatedButton.icon(
                onPressed: _handleExport,
                icon: const Icon(Icons.file_download),
                label: const Text(
                  'XUẤT FILE BÁO CÁO',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(250, 50),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
