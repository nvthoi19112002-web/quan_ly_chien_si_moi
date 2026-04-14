import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as pv;

import 'package:realm/realm.dart';
import 'package:intl/intl.dart'; // Dùng để định dạng ngày tháng

import '../../../../data/models/01_can_bo_model.dart';
import '../../../../data/models/02_unit_model.dart';
import '../../../../utils/database/realm_exim_service.dart';
import '../../../../utils/enums/bulk_action_enum.dart';
import '../../../../utils/report_constants.dart'; // Thêm ReportType
import '../../../../utils/word/word_export_service.dart';
import '../../../report/application/report_filters.dart';
import '../../application/can_bo_detail_form_notifier.dart';
import '../../application/can_bo_list_notifier.dart';
import '../../application/can_bo_providers.dart';
import '../../application/unit_providers.dart';
import 'bulk_update_page.dart';
import 'can_bo_detail_page.dart';

// Đổi từ ConsumerWidget sang ConsumerStatefulWidget
class CanBoListPage extends ConsumerStatefulWidget {
  final UnitModel unit;

  const CanBoListPage({required this.unit, super.key});

  @override
  ConsumerState<CanBoListPage> createState() => _CanBoListPageState();
}

class _CanBoListPageState extends ConsumerState<CanBoListPage> {
  // Trạng thái cho chức năng Xuất báo cáo
  ReportType? _selectedReportType;
  final ExportService _exportService = ExportService();
  late final RealmExportImportService _realmService;

  final Set<String> _selectedCanBoIds = {};
  // Danh sách hiển thị sau khi lọc chính và phụ
  List<CanBoModel> _displayList = [];
  // Trạng thái chọn hàng (Key: CanBoModel ID, Value: Is selected for export)
  Map<String, bool> _selectedRows = {};

  // Controller cho chức năng lọc theo đặc điểm (Search)
  final TextEditingController _searchController = TextEditingController();

  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    // Lắng nghe sự thay đổi của danh sách chiến sĩ (RealmResults live update)
    // và cập nhật UI.
    _searchController.addListener(_applyFilters);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAndSetCurrentUnit();
    });
  }

  /// 1. Cập nhật trạng thái chọn (gọi khi checkbox của hàng được nhấn)
  void _toggleRowSelection(String canBoId, bool isSelected) {
    setState(() {
      if (isSelected) {
        _selectedCanBoIds.add(canBoId);
        _selectedRows[canBoId] = true;
      } else {
        _selectedCanBoIds.remove(canBoId);
        _selectedRows.remove(canBoId);
      }
    });
  }

  void _handleBulkAction(BulkAction action, CanBoListNotifier notifier) {
    final selectedIds = _selectedCanBoIds.toList();

    // Xử lý các thao tác yêu cầu ID đã chọn (DELETE, UPDATE, EXPORT)
    if (action != BulkAction.import) {
      if (selectedIds.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Vui lòng chọn ít nhất một cán bộ.')));
        return;
      }
    }

    switch (action) {
      case BulkAction.delete:
        // Cần định nghĩa hàm show dialog xác nhận xóa
        _showConfirmDeleteDialog(selectedIds, notifier);
        break;
      case BulkAction.update:
        // Chuyển hướng đến màn hình cập nhật form hàng loạt
        _navigateToBulkUpdatePage(selectedIds);
        break;
      case BulkAction.export:
        _exportSelectedData(selectedIds, 'json');
        break;
      case BulkAction.import:
        _importData('json');
        break;
    }
  }

  void _showConfirmDeleteDialog(List<String> ids, CanBoListNotifier notifier) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xác nhận xóa'),
          content: Text(
              'Bạn có chắc chắn muốn xóa ${ids.length} cán bộ đã chọn không?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(), // Hủy
              child: const Text('Hủy'),
            ),
            TextButton(
              // Nút xác nhận xóa
              onPressed: () async {
                Navigator.of(context).pop(); // Đóng dialog
                notifier.deleteCanBosByIds(ids);
                // 2. Cập nhật trạng thái cục bộ
                setState(() {
                  _selectedCanBoIds.clear(); // Bỏ chọn tất cả
                  _selectedRows.clear();
                });

                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Đã xóa thành công ${ids.length} cán bộ.')));
              },
              child: const Text('Xóa', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _navigateToBulkUpdatePage(List<String> ids) {
    if (ids.isEmpty) return; // Bảo vệ

    // ⭐️ LOGIC CHUYỂN HƯỚNG ⭐️
    // Giả định bạn có một BulkUpdatePage nhận danh sách ID
    // Dùng Navigator để chuyển hướng
    Navigator.of(context)
        .push(
      MaterialPageRoute(
        builder: (context) => BulkUpdatePage(
          canBoIds: ids,
        ),
      ),
    )
        .then((_) {
      // Sau khi quay lại từ trang cập nhật, làm mới danh sách
      //ref.invalidate(canBoListProvider);
      setState(() {
        _selectedCanBoIds.clear();
        _selectedRows.clear();
      });
    });

    print('Chuyển đến trang cập nhật hàng loạt cho ${ids.length} mục');
  }

  void _exportSelectedData(List<String> ids, String type) async {
    _realmService.exportDatabase();
  }

  void _importData(String type) async {
    _realmService.importDatabaseWithMerge();
  }

  void _navigateToChildUnit(BuildContext context, UnitModel childUnit) {
    // Điều hướng đến chính CanBoListPage nhưng với UnitModel mới (childUnit)
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          // ⚠️ QUAN TRỌNG: UnitModel mới được truyền vào constructor.
          // State của CanBoListPage sẽ tự động tải danh sách Cán bộ theo UnitModel mới.
          return CanBoListPage(unit: childUnit);
        },
      ),
    ).then((_) {
      // Khi quay lại từ đơn vị con, làm mới danh sách
      _loadAndSetCurrentUnit();
    });
  }

  Widget _buildChildUnitMenu(BuildContext context) {
    // Lấy danh sách đơn vị con từ UnitModel hiện tại
    final childUnits = widget.unit.childUnits;

    if (childUnits.isEmpty) {
      return const SizedBox
          .shrink(); // Không hiển thị gì nếu không có đơn vị con
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Đơn vị con:',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8.0, // Khoảng cách giữa các chip
            runSpacing: 4.0, // Khoảng cách giữa các hàng chip
            children: childUnits.map((childUnit) {
              return ActionChip(
                label: Text(childUnit.tenDonVi,
                    style: const TextStyle(fontSize: 14)),
                // Thêm icon để gợi ý hành động điều hướng
                avatar: const Icon(Icons.subdirectory_arrow_right, size: 14),
                backgroundColor: Theme.of(context)
                    .colorScheme
                    .primaryContainer
                    .withOpacity(0.5),
                onPressed: () {
                  _navigateToChildUnit(context, childUnit);
                },
              );
            }).toList(),
          ),
          const Divider(),
        ],
      ),
    );
  }

  void _loadAndSetCurrentUnit() {
    // 1. ⭐️ LẤY NOTIFIER BẰNG ref.read() ⭐️
    final unitNotifier = ref.read(currentUnitProvider.notifier);

    try {
      // 2. Chuyển đổi ID String sang ObjectId
      final unitObjectId = ObjectId.fromHexString(widget.unit.id.toString());

      // 3. Gọi hàm loadUnitById trên Notifier
      unitNotifier.loadUnitById(unitObjectId);
    } catch (e) {
      // Xử lý lỗi (ví dụ: ID không hợp lệ)
      unitNotifier.clearUnit();
      print('Lỗi khi tải Unit: $e');
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_applyFilters);
    _searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // LOGIC LỌC & XUẤT FILE
  // ==========================================================

  // Trong class _CanBoListPageState
// (Giả định bạn đã có: RealmResults<CanBoModel>? _allCanBoResults, List<CanBoModel> _displayList, Map<String, bool> _selectedRows)

  void _applyFilters() {
    // 1. Lấy danh sách gốc (RealmResults)
    final canBoNotifier = ref.read(canBoNotifierProvider.notifier);
    final allCanBoResults = canBoNotifier.getCanBosByUnit(widget.unit);

    // Convert sang List<CanBoModel> để dễ dàng xử lý lọc tiếp theo
    final List<CanBoModel> allCanBoList = allCanBoResults.toList();

    if (!mounted) return;

    // 2. LỌC CHÍNH (Theo ReportType) - SỬ DỤNG HÀM TÁCH LOGIC
    List<CanBoModel> primaryFilteredList;

    if (_selectedReportType != null) {
      // 🌟 DÙNG HÀM TỪ FILE report_filters.dart 🌟
      primaryFilteredList = getFilteredCanBoList(
        _selectedReportType!, // Đảm bảo không null
        allCanBoList,
      );
    } else {
      // Nếu không chọn ReportType, giữ nguyên danh sách gốc
      primaryFilteredList = allCanBoList;
    }

    // 3. LỌC PHỤ (Theo Search Text - Đa Tiêu chí)
    final query = _searchController.text.toLowerCase();

    List<CanBoModel> secondaryFilteredList = primaryFilteredList.where((canBo) {
      if (query.isEmpty) return true;

      // Logic tìm kiếm đa tiêu chí (giữ nguyên)
      final searchableText = _getSearchableText(canBo).toLowerCase();

      return searchableText.contains(query);
    }).toList();

    // 4. Cập nhật State
    setState(() {
      _displayList = secondaryFilteredList;

      // Đảm bảo trạng thái chọn hàng được cập nhật cho các chiến sĩ mới xuất hiện
      for (var canBo in primaryFilteredList) {
        if (!_selectedRows.containsKey(canBo.id.hexString)) {
          _selectedRows[canBo.id.hexString] = false;
        }
      }
    });
  }

// ==========================================================
// HÀM HELPER MỚI: TẠO CHUỖI TÌM KIẾM ĐA TIÊU CHÍ
// ==========================================================
  String _getSearchableText(CanBoModel canBo) {
    // Tập hợp tất cả các trường quan trọng (từ 15 models) vào một chuỗi duy nhất
    final buffer = StringBuffer();

    // I. THUỘC TÍNH TỪ CANBOMODEL CHÍNH
    buffer.write(' ${canBo.hoTen} ');
    buffer.write(' ${canBo.canBoCode} ');
    buffer.write(' ${canBo.gioiTinh} ');
    buffer.write(' ${canBo.danToc ?? ''} ');
    buffer.write(' ${canBo.tonGiao ?? ''} ');
    buffer.write(' ${canBo.capBac ?? ''} ');
    buffer.write(' ${canBo.chucVu ?? ''} ');

    // Định dạng ngày tháng (nếu cần tìm kiếm theo ngày)
    buffer.write(' ${DateFormat('dd/MM/yyyy').format(canBo.ngaySinh)} ');
    buffer.write(' ${canBo.ngaySinh.year} ');

    // II. THUỘC TÍNH TỪ CÁC MODELS LIÊN QUAN (Ví dụ: CCCD, Quá trình công tác)

    // 1. Thông tin CCCD
    final cccd = canBo.cccd; // Giả định trường cccd tồn tại
    if (cccd != null) {
      buffer.write(' ${cccd.soCCCD ?? ''} ');
      buffer.write(' ${cccd.noiCap ?? ''} ');
    }

    // 2. Thông tin Địa chỉ (Giả định Địa chỉ là List)
    for (var diaChi in canBo.diaChiList) {
      //buffer.write(' ${diaChi.diaChiDayDu ?? ''} ');
      //buffer.write(' ${diaChi.tinhThanh ?? ''} ');
    }

    // ... (Tiếp tục thêm các trường quan trọng từ 15 models khác)

    return buffer.toString();
  }

  // Hàm Xuất Báo Cáo
  void _handleExport() async {
    if (_selectedReportType == null) {
      _showSnackbar('Vui lòng chọn một mẫu báo cáo để xuất file.');
      return;
    }

    // Lọc danh sách chỉ những chiến sĩ được chọn VÀ thỏa mãn bộ lọc chính (Primary Filter)
    final exportList = _displayList.where((canBo) {
      return _selectedRows[canBo.id.hexString] ?? false;
    }).toList();

    if (exportList.isEmpty) {
      _showSnackbar('Không có chiến sĩ nào được chọn để xuất file.');
      return;
    }

    _showSnackbar(
        'Đang xuất file ${_selectedReportType!.title} cho ${exportList.length} chiến sĩ...');

    try {
      bool res = await _exportService.generateExcelReport(
        reportType: _selectedReportType!,
        filteredCanBoList: exportList,
      );
      if (!res) throw Exception('Không thể xuất file');
      _showSnackbar(
          'Xuất file Word thành công! Vui lòng kiểm tra thư mục tải về.',
          isError: false);
    } catch (e) {
      _showSnackbar('Lỗi xuất báo cáo: ${e.toString()}', isError: true);
      print('Export Error: $e');
    }
  }

  // Hàm Helper
  void _showSnackbar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  // Helper cho cột tiêu chí (Tùy chỉnh theo ReportType)

  // ==========================================================
  // WIDGET BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    // Nghe (watch) sự thay đổi của danh sách chiến sĩ để kích hoạt lại _applyFilters
    final canBoListNotifier = ref.watch(canBoListNotifierProvider.notifier);
    ref.watch(
        canBoListNotifierProvider); // Kích hoạt UI rebuild khi dữ liệu thay đổi

    // GỌI _applyFilters lần đầu và khi RealmResults thay đổi (sau rebuild)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final allResultsLength =
          canBoListNotifier.getCanBosByUnit(widget.unit).length;

      // ⭐️ LOGIC MỚI: Đảm bảo chạy lần đầu hoặc khi số lượng thay đổi ⭐️
      if (_isInitialLoad || allResultsLength != _displayList.length) {
        _applyFilters();
        if (_isInitialLoad) {
          // Đặt cờ về false sau lần load đầu tiên
          setState(() {
            _isInitialLoad = false;
          });
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('DS Quân Nhân - Đơn vị ${widget.unit.tenDonVi}'),
        actions: [
          // 1. Nút Nhập (Không cần chọn hàng)
          _buildImportButtons(canBoListNotifier),

          // 2. Menu Thao Tác Hàng Loạt (Chỉ hiện khi có mục được chọn)
          if (_selectedCanBoIds.isNotEmpty)
            _buildBulkActionsMenu(_selectedCanBoIds.length, canBoListNotifier),
          // NÚT XUẤT BÁO CÁO
          IconButton(
            icon: const Icon(Icons.file_download),
            tooltip: 'Xuất Báo Cáo Word',
            onPressed: _handleExport,
          ),
          // Nút thêm chiến sĩ mới
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Thêm chiến sĩ',
            onPressed: () => _navigateToAddCanBo(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildChildUnitMenu(context),
            // 1. CHỌN MẪU BÁO CÁO (Dropdown)
            DropdownButtonFormField<ReportType>(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Chọn Mẫu Báo Cáo (Lọc Chính)',
              ),
              value: _selectedReportType,
              hint: const Text('Chọn mẫu để lọc danh sách'),
              items: ReportType.values.map((ReportType type) {
                return DropdownMenuItem<ReportType>(
                  value: type,
                  child: Text('[${type.title}]'),
                );
              }).toList(),
              onChanged: (ReportType? newValue) {
                setState(() {
                  _selectedReportType = newValue;
                  _applyFilters(); // Áp dụng bộ lọc chính và phụ
                });
              },
            ),
            const SizedBox(height: 10),

            // 2. LỌC THEO ĐẶC ĐIỂM (Search)
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Lọc theo Họ tên/Mã số (Lọc Phụ)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 10),

            // 3. BẢNG DANH SÁCH (DataTable)
            Expanded(
              child: _displayList.isEmpty && _selectedReportType != null
                  ? const Center(
                      child:
                          Text('Không có chiến sĩ nào khớp với tiêu chí lọc.'))
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: [
                          DataColumn(
                              label: const Text('Chọn'),
                              onSort: (columnIndex, ascending) {
                                setState(() {
                                  // Kiểm tra xem hiện tại đã chọn tất cả chưa (chỉ tính _displayList)
                                  bool allSelected = _displayList.every(
                                      (canBo) =>
                                          _selectedRows[canBo.id.hexString] ??
                                          false);

                                  final bool selectAll =
                                      !allSelected; // Trạng thái mới (chọn tất cả nếu chưa chọn)

                                  _displayList.forEach((canBo) {
                                    String canBoId = canBo.id.hexString;

                                    if (canBo.isValid) {
                                      _selectedRows[canBoId] = selectAll;

                                      // ⭐️ CẬP NHẬT TRẠNG THÁI _selectedCanBoIds ⭐️
                                      if (selectAll) {
                                        _selectedCanBoIds.add(canBoId);
                                      } else {
                                        _selectedCanBoIds.remove(canBoId);
                                      }
                                    }
                                  });
                                });
                              }),
                          const DataColumn(label: Text('TT')),
                          const DataColumn(label: Text('Họ và Tên')),
                          const DataColumn(label: Text('Mã Số')),
                          const DataColumn(label: Text('Ngày tháng năm sinh')),
                          // ⭐️ THÊM CỘT THAO TÁC ⭐️
                          const DataColumn(label: Text('Sửa')),
                          const DataColumn(label: Text('Xoá')),
                        ],
                        rows: _displayList
                            .asMap()
                            .entries
                            .map((entry) {
                              int index = entry.key;
                              CanBoModel canBo = entry.value;
                              if (canBo.isValid) {
                                String canBoId = canBo.id.hexString;
                                bool isSelected =
                                    _selectedRows[canBoId] ?? false;

                                return DataRow(
                                  selected: isSelected,
                                  onSelectChanged: (bool? value) {
                                    final bool newValue = value ?? false;
                                    setState(() {
                                      _selectedRows[canBoId] = newValue;
                                      if (newValue) {
                                        _selectedCanBoIds
                                            .add(canBoId); // THÊM ID
                                      } else {
                                        _selectedCanBoIds
                                            .remove(canBoId); // XÓA ID
                                      }
                                    });
                                  },
                                  cells: [
                                    DataCell(Checkbox(
                                      value: isSelected,
                                      onChanged: (bool? value) {
                                        final bool newValue = value ?? false;
                                        setState(() {
                                          _selectedRows[canBoId] = newValue;
                                          if (newValue) {
                                            _selectedCanBoIds
                                                .add(canBoId); // THÊM ID
                                          } else {
                                            _selectedCanBoIds
                                                .remove(canBoId); // XÓA ID
                                          }
                                        });
                                      },
                                    )),
                                    DataCell(Text((index + 1).toString())),
                                    DataCell(Text(canBo.hoTen)),
                                    DataCell(Text(canBo.canBoCode)),
                                    DataCell(Text(canBo.ngaySinh.toString())),
                                    // ⭐️ THÊM NÚT CHỈNH SỬA ⭐️
                                    DataCell(
                                      IconButton(
                                        icon: const Icon(Icons.edit,
                                            size: 20, color: Colors.blue),
                                        tooltip: 'Chỉnh sửa chiến sĩ',
                                        onPressed: () => _navigateToEditCanBo(
                                            context, canBo),
                                      ),
                                    ),
                                    DataCell(
                                      IconButton(
                                        icon: const Icon(Icons.delete,
                                            color: Colors.red),
                                        onPressed: () {
                                          // Hiển thị hộp thoại xác nhận trước khi xóa
                                          _showDeleteConfirmation(context,
                                              canBo, canBoListNotifier);
                                        },
                                      ),
                                    )
                                  ],
                                );
                              }
                            })
                            .whereType<DataRow>()
                            .toList(),
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddCanBo(context),
        child: const Icon(Icons.person_add),
      ),
    );
  }

  // ... (Hàm _navigateToAddCanBo - giữ nguyên)
  void _navigateToAddCanBo(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // 🌟 Đảm bảo Provider được tạo ở CẤP CAO hơn trang CanBoDetailPage 🌟
        builder: (ctx) => pv.ChangeNotifierProvider<CanBoDetailFormNotifier>(
          create: (_) => CanBoDetailFormNotifier(
              initialCanBo: null), // truyền canBo nếu là sửa
          child: CanBoDetailPage(canBo: null, unit: widget.unit),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(
      BuildContext context, CanBoModel canBo, CanBoListNotifier notifier) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xác nhận Xóa'),
          content: Text(
              'Bạn có chắc chắn muốn xóa cán bộ "${canBo.hoTen}" khỏi hệ thống không?'),
          actions: <Widget>[
            TextButton(
              child: const Text('Hủy'),
              onPressed: () {
                Navigator.of(context).pop(); // Đóng hộp thoại
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Xóa', style: TextStyle(color: Colors.white)),
              onPressed: () {
                // ⭐️ GỌI HÀM XÓA ⭐️
                notifier.deleteCanBo(canBo);
                Navigator.of(context).pop(); // Đóng hộp thoại sau khi xóa
              },
            ),
          ],
        );
      },
    );
  }

  // ⭐️ HÀM ĐIỀU HƯỚNG MỚI: CHỈNH SỬA chiến sĩ ⭐️
  void _navigateToEditCanBo(BuildContext context, CanBoModel canBo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // 🌟 Đảm bảo Provider được tạo ở CẤP CAO hơn trang CanBoDetailPage 🌟
        builder: (ctx) => pv.ChangeNotifierProvider<CanBoDetailFormNotifier>(
          create: (_) => CanBoDetailFormNotifier(
              initialCanBo: canBo), // truyền canBo nếu là sửa
          child: CanBoDetailPage(canBo: canBo, unit: widget.unit),
        ),
      ),
    );
  }

  // Hàm xây dựng menu và nút import (Đặt trong _CanBoListPageState)
  Widget _buildBulkActionsMenu(int selectedCount, CanBoListNotifier notifier) {
    return PopupMenuButton<BulkAction>(
      onSelected: (action) => _handleBulkAction(action, notifier),
      icon: const Icon(Icons.settings),
      tooltip: 'Thao tác hàng loạt ($selectedCount mục)',
      itemBuilder: (BuildContext context) => <PopupMenuEntry<BulkAction>>[
        const PopupMenuItem<BulkAction>(
          value: BulkAction.delete,
          child: ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Xóa hàng loạt')),
        ),
        const PopupMenuItem<BulkAction>(
          value: BulkAction.update,
          child: ListTile(
              leading: Icon(Icons.edit_square, color: Colors.blue),
              title: Text('Cập nhật hàng loạt')),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<BulkAction>(
          value: BulkAction.export,
          child: ListTile(
              leading: const Icon(Icons.download),
              title: Text('Xuất JSON ($selectedCount)')),
        ),
      ],
    );
  }

  Widget _buildImportButtons(CanBoListNotifier notifier) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.file_upload),
          tooltip: 'Nhập từ JSON',
          onPressed: () => _handleBulkAction(BulkAction.import, notifier),
        ),
      ],
    );
  }
}
