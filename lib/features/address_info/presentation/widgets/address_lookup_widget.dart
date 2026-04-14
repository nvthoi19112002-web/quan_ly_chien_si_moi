import 'package:flutter/material.dart';
import 'package:collection/collection.dart';
import 'package:dropdown_search/dropdown_search.dart'; // ⭐️ CẦN CÀI ĐẶT THƯ VIỆN NÀY ⭐️

// Giả định các models và services đã được import đúng
import '../../../../data/models/commune_model.dart';
import '../../../../data/models/province_model.dart';
import '../../../../data/models/old_address_models.dart';
import '../../../../utils/address/address_service.dart';
import '../../../../utils/address/old_address_service.dart';
import '../../../../utils/address/address_mapping_service.dart';
import '../../../../utils/address/address_mapping_service.dart'; // Import AddressMapping

// Extension giúp tìm kiếm an toàn (Nếu chưa có ở file chung)
extension IterableExtension<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

class AddressLookupWidget extends StatefulWidget {
  const AddressLookupWidget({super.key});

  @override
  State<AddressLookupWidget> createState() => _AddressLookupWidgetState();
}

class _AddressLookupWidgetState extends State<AddressLookupWidget> {
  // Biến trạng thái để lưu trữ đối tượng đã chọn (INPUT/OUTPUT)
  ProvinceModel? _selectedTinhNew;
  CommuneModel? _selectedXaNew;
  ProvinceOldModel? _selectedTinhOld;
  WardOldModel? _selectedXaOld;
  DistrictOldModel? _selectedHuyenOld;

  // Danh sách các tùy chọn cho dropdown
  List<ProvinceModel> _provincesNew = [];
  List<CommuneModel> _communesNew = [];
  List<ProvinceOldModel> _provincesOld = [];
  List<WardOldModel> _communesOld = [];
  List<DistrictOldModel> _districtsOld = [];

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAllAddressLists();
  }

  void _loadAllAddressLists() async {
    setState(() => _isLoading = true);
    // Đảm bảo tất cả dữ liệu nền đã tải
    await addressService.loadAddressData();
    await oldAddressService.loadOldAddressData();
    await addressMappingService.loadMappingData();

    if (mounted) {
      setState(() {
        _provincesNew = addressService.getAllProvinces();
        _provincesOld = oldAddressService.getAllProvinces();

        // Khởi tạo danh sách Xã/Phường Cũ ban đầu (có thể để rỗng hoặc load tất cả)
        // Load tất cả xã/phường cũ (tạm thời)
        _communesOld = oldAddressService.getAllWards();

        _isLoading = false;
      });
    }
  }

  // --- HÀM TRA CỨU MỚI (NEW -> OLD) ---
  Future<void> _lookupNewAddress() async {
    setState(() => _isLoading = true);

    final pNew = _selectedTinhNew;
    final cNew = _selectedXaNew;

    // Xóa kết quả ở ô CŨ (reset đối tượng output)
    setState(() {
      _selectedTinhOld = null;
      _selectedXaOld = null;
    });

    if (pNew != null && cNew != null) {
      // 1. Tra cứu ngược (1 Mới -> N Cũ)
      final List<AddressMapping> oldMappings =
          addressMappingService.findMappingsByNewWardId(cNew.code);

      if (oldMappings.isNotEmpty) {
        final firstMapping = oldMappings.first;

        // 2. Cập nhật kết quả CŨ (Output)
        // Tra cứu lại đối tượng Old để hiển thị trong Dropdown
        final ProvinceOldModel? foundPOld =
            oldAddressService.findProvinceByCode(firstMapping.cityIdOld);

        // Vì Xã cũ có thể bị sáp nhập, ta không tìm WardOldModel cụ thể mà chỉ hiển thị tên.
        // Tuy nhiên, để làm Dropdown Output chính xác, ta cần tìm một WardOldModel (lấy cái đầu tiên)
        final DistrictOldModel? foundDOld =
            oldAddressService.findDistrictByCode(firstMapping.districtIdOld);
        final WardOldModel? foundWOld = foundDOld != null
            ? oldAddressService.findWardByName(
                firstMapping.wardNameOld, foundDOld.code)
            : null;

        setState(() {
          _selectedTinhOld = foundPOld;
          _selectedXaOld = foundWOld; // Chỉ hiển thị Xã cũ đầu tiên
        });

        final oldDetails = oldMappings
            .map((m) => '${m.wardNameOld} (H. ${m.districtNameOld})')
            .join('; ');

        _showConversionDetail(
            'Chuyển đổi từ ${cNew.name} (Mới)', 'Sáp nhập từ: $oldDetails');
        _showSuccess('✅ Tìm thấy địa chỉ mới và ánh xạ cũ thành công.');
      } else {
        _showError('❌ Không tìm thấy ánh xạ cũ cho địa chỉ này.');
      }
    } else {
      _showError('❌ Vui lòng chọn đủ Tỉnh/Thành phố và Xã/Phường mới.');
    }

    setState(() => _isLoading = false);
  }

  Future<void> _lookupOldAddress() async {
    setState(() => _isLoading = true);

    final pOld = _selectedTinhOld;
    //final dOld = _selectedHuyenOld; // ⭐️ Dùng Huyện cũ đã chọn ⭐️
    final cOld = _selectedXaOld;

    // Xóa kết quả ở ô MỚI (reset đối tượng output)
    setState(() {
      _selectedTinhNew = null;
      _selectedXaNew = null;
    });

    // ⭐️ BẮT BUỘC CÓ HỆ THỐNG 3 CẤP ⭐️
    if (pOld != null && cOld != null) {
      // 1. Mapping (1 Cũ -> 1 Mới)
      // Sử dụng cOld.code (Ward/Xã Code) cho việc mapping
      final newAddressData = addressMappingService.mapOldWardToNew(cOld.code);

      if (newAddressData != null) {
        // ... (Cập nhật kết quả MỚI giữ nguyên) ...
        final ProvinceModel? foundPNew =
            addressService.findProvinceByCode(newAddressData['city_id_new']!);
        final CommuneModel? foundCNew =
            addressService.findCommuneByCode(newAddressData['ward_id_new']!);

        setState(() {
          _selectedTinhNew = foundPNew;
          _selectedXaNew = foundCNew;
        });
        _showSuccess(
            '✅ Chuyển đổi thành công: ${cOld.name} Cũ) -> ${newAddressData['ward_name_new']} (Mới)');
      } else {
        _showError('❌ Không tìm thấy ánh xạ mới cho địa chỉ cũ này.');
      }
    } else {
      // ⭐️ Cập nhật thông báo lỗi ⭐️
      _showError(
          '❌ Vui lòng chọn đủ Tỉnh/Thành phố, Quận/Huyện và Xã/Phường cũ.');
    }

    setState(() => _isLoading = false);
  }

// --- HÀM UI PHỤ TRỢ ---

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red));
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.green));
  }

  // Hiển thị chi tiết sáp nhập
  void _showConversionDetail(String title, String detail) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Text(detail),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }

  // ⭐️ HÀM XÂY DỰNG SEARCHABLE DROPDOWN ⭐️
  Widget _buildSearchableDropdown<T>({
    T? selectedItem,
    required String label,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    required String Function(T) itemAsString,
    required bool enabled,
    required bool Function(T, T) compareFn,
  }) {
    // Cấu hình Pop-up (menu) với tính năng tìm kiếm
    final popupProps = PopupProps<T>.menu(
        showSearchBox: true,
        fit: FlexFit.loose,
        searchFieldProps: TextFieldProps(
            decoration: InputDecoration(
                labelText: "Tìm kiếm $label...",
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8))))));

    // Cấu hình trang trí (dropdown field)
    final decoratorProps = DropDownDecoratorProps(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
        filled: !enabled,
        fillColor: enabled ? Colors.white : Colors.grey.shade100,
      ),
    );

    return DropdownSearch<T>(
      key: ValueKey(label), // Key độc nhất
      selectedItem: selectedItem,
      items: (filter, props) => _filterItems<T>(filter, items, itemAsString),
      itemAsString: itemAsString,
      onChanged: enabled ? onChanged : null,
      enabled: enabled,
      popupProps: popupProps, // Áp dụng cấu hình Pop-up
      decoratorProps: decoratorProps, // Áp dụng cấu hình trang trí
      compareFn: compareFn,
    );
  }

  Future<List<T>> _filterItems<T>(
      String filter, List<T> allItems, String Function(T) itemAsString) async {
    if (filter.isEmpty) {
      return allItems;
    }
    final normalizedFilter = filter.toLowerCase().trim();

    return allItems.where((item) {
      final name = itemAsString(item).toLowerCase();
      // Lọc theo tên chứa chuỗi tìm kiếm
      return name.contains(normalizedFilter);
    }).toList();
  }

  // Hàm xây dựng Input/Output ReadOnly
  Widget _buildInput(String text, String label, {Key? key}) {
    return TextFormField(
      key: key,
      initialValue: text,
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        isDense: true,
        filled: true,
        fillColor: Colors.grey.shade100,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const Text('Tra Cứu Chuyển Đổi Địa Chỉ Hành Chính',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(),

          // ----------------------------------------------------
          // Phần 1: CŨ -> MỚI (INPUT: Tỉnh/Xã Cũ, OUTPUT: Tỉnh/Xã Mới)
          // ----------------------------------------------------
          _buildLookupSection(
            'CŨ',
            // 1. inputTopWidget (Tỉnh Cũ Input)
            _buildSearchableDropdown<ProvinceOldModel>(
              label: 'Tỉnh/TP Cũ (Input)',
              selectedItem: _selectedTinhOld,
              items: _provincesOld, // Đã sửa items thành allItems (nếu cần)
              itemAsString: (p) => p.name,
              enabled: !_isLoading,
              compareFn: (item1, item2) => item1.code == item2.code,
              onChanged: (p) {
                setState(() {
                  _selectedTinhOld = p;
                  _selectedHuyenOld = null;
                  _selectedXaOld = null;
                  _communesOld = [];
                  if (p != null) {
                    // LỌC XÃ/PHƯỜNG CŨ THEO MÃ TỈNH CŨ
                    _communesOld =
                        oldAddressService.getWardsByProvinceCode(p.code);
                  }
                });
              },
            ),

            // 3. inputBottomWidget (Xã Cũ Input)
            _buildSearchableDropdown<WardOldModel>(
              label: 'Xã/Phường Cũ (Input)',
              selectedItem: _selectedXaOld,
              items: _communesOld, // Danh sách động theo Tỉnh
              itemAsString: (c) => c.name,
              enabled: !_isLoading && _selectedTinhOld != null,
              compareFn: (item1, item2) => item1.code == item2.code,
              onChanged: (c) => setState(() => _selectedXaOld = c),
            ),
            // Hàm tra cứu
            _lookupOldAddress,
          ),

          const SizedBox(height: 30),

          // ----------------------------------------------------
          // Phần 2: MỚI -> CŨ (INPUT: Tỉnh/Xã Mới, OUTPUT: Tỉnh/Xã Cũ)
          // ----------------------------------------------------
          _buildLookupSection(
            'MỚI',
            // 1. inputTopWidget (Tỉnh Mới Input) - ĐÚNG
            _buildSearchableDropdown<ProvinceModel>(
              label: 'Tỉnh/TP Mới (Input)',
              selectedItem: _selectedTinhNew,
              items: _provincesNew,
              itemAsString: (p) => p.name,
              enabled: !_isLoading,
              compareFn: (item1, item2) => item1.code == item2.code,
              onChanged: (p) {
                setState(() {
                  _selectedTinhNew = p;
                  _selectedXaNew = null;
                  _communesNew = p != null
                      ? addressService.getCommunesByProvinceCode(p.code)
                      : [];
                });
              },
            ),

            // 3. inputBottomWidget (Xã Mới Input) - ĐÚNG
            _buildSearchableDropdown<CommuneModel>(
              label: 'Xã/Phường Mới (Input)',
              selectedItem: _selectedXaNew,
              items: _communesNew,
              itemAsString: (c) => c.name,
              enabled: !_isLoading && _selectedTinhNew != null,
              compareFn: (item1, item2) => item1.code == item2.code,
              onChanged: (c) => setState(() => _selectedXaNew = c),
            ),

            // Hàm tra cứu
            _lookupNewAddress,
          ),

          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(top: 10.0),
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }

  // Hàm tạo Section UI
  Widget _buildLookupSection(
    String direction,
    Widget inputTopWidget, // Dropdown Tỉnh Input
    Widget inputBottomWidget, // Dropdown Xã Input
    VoidCallback onLookup,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tiêu đề Section
        Text('Tra Cứu $direction -> ${direction == 'MỚI' ? 'CŨ' : 'MỚI'}',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),

        // Hàng 1: Tỉnh Input (Chiếm toàn bộ chiều rộng)
        Row(
          children: [
            Expanded(
                child: inputTopWidget), // ⭐️ Chỉ còn một Expanded Dropdown ⭐️
          ],
        ),
        const SizedBox(height: 16),

        // Hàng 2: Xã Input (Chiếm toàn bộ chiều rộng)
        Row(
          children: [
            Expanded(
                child:
                    inputBottomWidget), // ⭐️ Chỉ còn một Expanded Dropdown ⭐️
          ],
        ),
        const SizedBox(height: 25),

        // Button tìm kiếm
        Center(
          child: ElevatedButton.icon(
            onPressed: !_isLoading ? onLookup : null,
            icon: const Icon(Icons.search),
            label: Text('Tìm kiếm & Chuyển đổi $direction'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(250, 45),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
