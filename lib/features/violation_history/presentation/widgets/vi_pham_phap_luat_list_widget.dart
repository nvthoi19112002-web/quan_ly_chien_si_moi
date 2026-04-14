// lib/features/violations/presentation/widgets/vi_pham_phap_luat_list_widget.dart

import 'package:flutter/material.dart';
import '../../../../data/models/05_vi_pham_phap_luat_model.dart';
import 'vi_pham_phap_luat_item_form.dart'; // Import form cá nhân

class ViPhamPhapLuatListWidget extends StatefulWidget {
  final List<ViPhamPhapLuatModel> initialList;
  final ValueChanged<List<ViPhamPhapLuatModel>> onListChanged;

  const ViPhamPhapLuatListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  State<ViPhamPhapLuatListWidget> createState() =>
      _ViPhamPhapLuatListWidgetState();
}

class _ViPhamPhapLuatListWidgetState extends State<ViPhamPhapLuatListWidget> {
  late List<ViPhamPhapLuatModel> _violations; // Trạng thái danh sách

  @override
  void initState() {
    super.initState();
    _violations = List.from(widget.initialList);
  }

  void _showViolationDialog(
      {ViPhamPhapLuatModel? itemToEdit, int? index}) async {
    final newItem = await showDialog<ViPhamPhapLuatModel>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(itemToEdit == null ? 'Thêm Vi Phạm' : 'Sửa Vi Phạm'),
        content: SizedBox(
          width: MediaQuery.of(context).size.width *
              0.8, // Chiều rộng cho form phức tạp
          child: ViPhamPhapLuatItemForm(initialData: itemToEdit),
        ),
      ),
    );

    if (newItem != null) {
      setState(() {
        if (itemToEdit == null) {
          _violations.add(newItem);
        } else {
          _violations[index!] = newItem;
        }
        widget.onListChanged(_violations);
      });
    }
  }

  void _deleteViolation(int index) {
    setState(() {
      _violations.removeAt(index);
      widget.onListChanged(_violations);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tổng cộng: ${_violations.length} mục',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              onPressed: () => _showViolationDialog(),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (_violations.isEmpty)
          const Center(
              child: Text('Chưa có mục vi phạm pháp luật nào được thêm.')),
        ..._violations.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return ListTile(
            title: Text('${item.tenNguoiViPham} (${item.quanHe})'),
            subtitle:
                Text('${item.noiDungViPham} - Xử lý: ${item.hinhThucXuLy}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () =>
                      _showViolationDialog(itemToEdit: item, index: index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _deleteViolation(index),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
