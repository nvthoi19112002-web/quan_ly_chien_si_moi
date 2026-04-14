// lib/features/address_info/presentation/widgets/dia_chi_form_widget.dart

import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/06_dia_chi_model.dart';
import '../../../../data/models/commune_model.dart';
import '../../../../data/models/province_model.dart';
import '../../../../utils/address/address_service.dart'; // ⚠️ Cần đảm bảo đường dẫn chính xác
import '../../../../utils/enums/address_type_enum.dart';
import 'address_lookup_widget.dart'; // ⚠️ Cần đảm bảo đường dẫn chính xác

// Extension giúp tìm kiếm an toàn
extension IterableExtension<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

class DiaChiFormWidget extends StatefulWidget {
  final DiaChiModel? initialData;
  final List<AddressType> availableAddressTypes;
  final ProvinceModel? scannedProvince;
  final CommuneModel? scannedCommune;

  const DiaChiFormWidget({
    this.initialData,
    this.availableAddressTypes = AddressType.values,
    this.scannedProvince, // 🌟 Nhận Province đã quét 🌟
    this.scannedCommune, // 🌟 Nhận Commune đã quét 🌟
    super.key,
  });

  @override
  DiaChiFormWidgetState createState() => DiaChiFormWidgetState();
}

class DiaChiFormWidgetState extends State<DiaChiFormWidget> {
  final _formKey = GlobalKey<FormState>();
  // Thay thế _loaiDiaChiController bằng biến trạng thái
  AddressType? _selectedAddressType;
  final _thonController = TextEditingController();

  // Biến trạng thái Drop-down cho Địa chỉ
  List<ProvinceModel> _provinces = [];
  List<CommuneModel> _communes = [];

  ProvinceModel? _selectedProvince;
  CommuneModel? _selectedCommune;

  bool _isDataLoading = true;

  bool validate() {
    return _formKey.currentState?.validate() ?? false;
  }

  // Hàm tải dữ liệu Tỉnh/Thành phố
  Future<void> _loadAdministrativeUnits() async {
    // ⚠️ Đảm bảo addressService được khởi tạo (như trong file service bạn cung cấp)
    await addressService.loadAddressData();

    if (mounted) {
      setState(() {
        _provinces = addressService.getAllProvinces();
        _isDataLoading = false;
        _initializeSelectedValues();
        _applyScannedData();
      });
    }
  }

  // 🌟 HÀM MỚI: ÁP DỤNG DỮ LIỆU ĐỊA CHỈ TỪ QUÉT CCCD 🌟
  void _applyScannedData() {
    // Chỉ áp dụng dữ liệu quét khi KHÔNG phải là SỬA ĐỊA CHỈ CŨ
    if (widget.initialData != null) return;

    if (widget.scannedProvince != null) {
      // 1. Tìm Province Model trong danh sách đã tải bằng tên (để lấy đối tượng chuẩn)
      final foundProvince = IterableExtension(_provinces)
          .firstWhereOrNull((p) => p.name == widget.scannedProvince!.name);

      if (foundProvince != null) {
        // 2. Cập nhật tỉnh đã chọn
        _selectedProvince = foundProvince;

        // 3. Tải danh sách xã/phường cho tỉnh này
        _communes =
            addressService.getCommunesByProvinceCode(foundProvince.code);

        // 4. Tìm và cập nhật xã/phường đã quét (nếu có)
        if (widget.scannedCommune != null) {
          _selectedCommune = IterableExtension(_communes)
              .firstWhereOrNull((c) => c.name == widget.scannedCommune!.name);
        }

        // 5. Thêm setState để UI cập nhật với các giá trị đã quét
        // (setState đã được gọi trong _loadAdministrativeUnits, nên bước này có thể không cần thiết
        // nếu logic _applyScannedData nằm trong setState của _loadAdministrativeUnits)
        // Tuy nhiên, nếu bạn gọi hàm này độc lập, bạn sẽ cần nó.
        // Trong trường hợp này, vì nó được gọi ngay sau _initializeSelectedValues (trong setState), nó sẽ hoạt động.
      }
    }
  }

  // Hàm khởi tạo giá trị đã chọn ban đầu
  void _initializeSelectedValues() {
    final initialData = widget.initialData;
    if (initialData != null && _provinces.isNotEmpty) {
      _selectedAddressType = initialData.loaiDiaChi?.toAddressType();

      _selectedProvince = IterableExtension(_provinces)
          .firstWhereOrNull((p) => p.name == initialData.tinhName);

      if (_selectedProvince != null) {
        _communes =
            addressService.getCommunesByProvinceCode(_selectedProvince!.code);

        _selectedCommune = IterableExtension(_communes)
            .firstWhereOrNull((c) => c.name == initialData.xaName);
      }

      _thonController.text = initialData.thon ?? '';
    }
    if (_selectedAddressType == null) {
      const defaultType = AddressType.choOHienNay;

      // Kiểm tra xem loại mặc định có trong danh sách hợp lệ không
      if (widget.availableAddressTypes.contains(defaultType)) {
        _selectedAddressType = defaultType;
      } else {
        // Nếu không thể dùng loại mặc định (vì nó đã được dùng),
        // hãy chọn loại đầu tiên trong danh sách hợp lệ nếu có.
        _selectedAddressType = IterableExtension(widget.availableAddressTypes)
            .firstWhereOrNull((e) => true);
      }
    }
  }

  // Hàm cập nhật danh sách Dropdown khi Tỉnh thay đổi
  void _onProvinceChanged(ProvinceModel? newProvince) {
    setState(() {
      _selectedProvince = newProvince;
      _selectedCommune = null;

      if (newProvince != null) {
        _communes = addressService.getCommunesByProvinceCode(newProvince.code);
      } else {
        _communes = [];
      }
    });
  }

  // ⭐️ HÀM PUBLIC: Trả về Model cuối cùng ⭐️
  DiaChiModel? getFinalModel() {
    // Tùy chọn: Thêm validation cơ bản
    if (_selectedAddressType == null || _selectedProvince == null) {
      return null;
    }

    return DiaChiModel(
      widget.initialData?.id ?? ObjectId(),
      loaiDiaChi: _selectedAddressType?.value,
      tinhName: _selectedProvince?.name,
      xaName: _selectedCommune?.name,
      thon: _thonController.text.trim(),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadAdministrativeUnits();
    // ❌ Không addListener cho _thonController
  }

  @override
  void dispose() {
    _thonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isDataLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // ⚠️ Lưu ý: Thêm Form Widget bao quanh nếu muốn dùng TextFormField.validator
    return Form(
        key: _formKey, // ⭐️ Gán Form Key ⭐️
        child: Column(
          children: [
            // 1. Dropdown Loại Địa Chỉ
            DropdownButtonFormField<AddressType>(
              value: _selectedAddressType,
              decoration: const InputDecoration(
                  labelText: 'Loại Địa Chỉ', border: OutlineInputBorder()),
              items:
                  // Logic lọc và thêm loại đang sửa phải được thực hiện ở Widget cha (DiaChiListWidget)
                  widget.availableAddressTypes
                      .map((type) => DropdownMenuItem(
                            value: type,
                            child: Text(type.displayName),
                          ))
                      .toList(),
              onChanged: (newType) {
                setState(() {
                  _selectedAddressType = newType;
                });
              },
              validator: (value) =>
                  value == null ? 'Vui lòng chọn loại địa chỉ' : null,
            ),

            const SizedBox(height: 16),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 2. Dropdown Tỉnh/Thành phố
                Expanded(
                  child: DropdownButtonFormField<ProvinceModel>(
                    value: _selectedProvince,
                    decoration: const InputDecoration(
                      labelText: 'Tỉnh/Thành phố',
                      border: OutlineInputBorder(),
                    ),
                    items: _provinces
                        .map((province) => DropdownMenuItem(
                              value: province,
                              child: Text(province.name),
                            ))
                        .toList(),
                    onChanged: _onProvinceChanged,
                    validator: (value) =>
                        value == null ? 'Vui lòng chọn Tỉnh' : null,
                  ),
                ),
                const SizedBox(width: 16),

                // 3. Dropdown Xã/Phường
                Expanded(
                  child: DropdownButtonFormField<CommuneModel>(
                    value: _selectedCommune,
                    decoration: const InputDecoration(
                      labelText: 'Phường/Xã',
                      border: OutlineInputBorder(),
                    ),
                    items: _communes
                        .map((commune) => DropdownMenuItem(
                              value: commune,
                              child: Text(commune.name),
                            ))
                        .toList(),
                    onChanged: (newCommune) {
                      setState(() {
                        _selectedCommune = newCommune;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Vui lòng chọn Xã/Phường' : null,
                    hint: _selectedProvince == null
                        ? const Text('Chọn Tỉnh trước')
                        : null,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 4. Thôn/Số nhà (Text Input)
            TextFormField(
              controller: _thonController,
              decoration: const InputDecoration(labelText: 'Thôn/Số nhà/Đường'),
              // ❌ Không cần onChanged vì dữ liệu chỉ được lấy khi gọi getFinalModel()
            ),
            ElevatedButton.icon(
              onPressed: _showLookupDialog,
              icon: const Icon(Icons.compare_arrows),
              label: const Text('Tra Cứu Địa Chỉ Chuyển Đổi (Mới <-> Cũ)'),
            ),

            const SizedBox(height: 16),
          ],
        ));
  }

  // Hàm hiển thị Dialog Tra Cứu
  void _showLookupDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return const Dialog(
          child: AddressLookupWidget(), // ⭐️ Sử dụng Widget Tra Cứu mới ⭐️
        );
      },
    );
  }
}
