// lib/features/social_media/presentation/widgets/mang_xa_hoi_list_widget.dart

import 'package:flutter/material.dart';
import '../../../../data/models/11_mang_xa_hoi_model.dart';
import 'mang_xa_hoi_item_form.dart'; // Import form cá nhân

class MangXaHoiListWidget extends StatefulWidget {
  final List<MangXaHoiModel> initialList;
  final ValueChanged<List<MangXaHoiModel>> onListChanged;

  const MangXaHoiListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  State<MangXaHoiListWidget> createState() => _MangXaHoiListWidgetState();
}

class _MangXaHoiListWidgetState extends State<MangXaHoiListWidget> {
  late List<MangXaHoiModel> _socialAccounts;

  @override
  void initState() {
    super.initState();
    _socialAccounts = List.from(widget.initialList);
  }

  void _showItemDialog({MangXaHoiModel? itemToEdit, int? index}) async {
    final newItem = await showDialog<MangXaHoiModel>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(itemToEdit == null ? 'Thêm Tài Khoản' : 'Sửa Tài Khoản'),
        content: SizedBox(
          width: MediaQuery.of(ctx).size.width * 0.8,
          child: MangXaHoiItemForm(initialData: itemToEdit),
        ),
      ),
    );

    if (newItem != null) {
      setState(() {
        if (itemToEdit == null) {
          _socialAccounts.add(newItem);
        } else {
          _socialAccounts[index!] = newItem;
        }
        widget.onListChanged(_socialAccounts);
      });
    }
  }

  void _deleteItem(int index) {
    setState(() {
      _socialAccounts.removeAt(index);
      widget.onListChanged(_socialAccounts);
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
            Text('Tổng cộng: ${_socialAccounts.length} tài khoản',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              onPressed: () => _showItemDialog(),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (_socialAccounts.isEmpty)
          const Center(
              child: Text('Chưa có thông tin mạng xã hội nào được thêm.')),
        ..._socialAccounts.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return ListTile(
            title: Text('${item.nenTang}: ${item.taiKhoan}'),
            subtitle: Text(item.ghiChu ?? 'N/A'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () =>
                      _showItemDialog(itemToEdit: item, index: index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _deleteItem(index),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
