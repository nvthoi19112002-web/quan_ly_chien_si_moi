// lib/features/tattoos/presentation/widgets/hinh_xam_list_widget.dart

import 'package:flutter/material.dart';
import '../../../../data/models/10_thong_tin_hinh_xam_model.dart';
import 'hinh_xam_item_form.dart'; // Import form cá nhân

class HinhXamListWidget extends StatefulWidget {
  final List<ThongTinHinhXamModel> initialList;
  final ValueChanged<List<ThongTinHinhXamModel>> onListChanged;

  const HinhXamListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  State<HinhXamListWidget> createState() => _HinhXamListWidgetState();
}

class _HinhXamListWidgetState extends State<HinhXamListWidget> {
  late List<ThongTinHinhXamModel> _tattoos; // Trạng thái danh sách

  @override
  void initState() {
    super.initState();
    _tattoos = List.from(widget.initialList);
  }

  void _showItemDialog({ThongTinHinhXamModel? itemToEdit, int? index}) async {
    final newItem = await showDialog<ThongTinHinhXamModel>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(itemToEdit == null ? 'Thêm Hình Xăm' : 'Sửa Hình Xăm'),
        content: SizedBox(
          width: MediaQuery.of(ctx).size.width * 0.8,
          child: HinhXamItemForm(initialData: itemToEdit),
        ),
      ),
    );

    if (newItem != null) {
      setState(() {
        if (itemToEdit == null) {
          _tattoos.add(newItem);
        } else {
          _tattoos[index!] = newItem;
        }
        widget.onListChanged(_tattoos);
      });
    }
  }

  void _deleteItem(int index) {
    setState(() {
      _tattoos.removeAt(index);
      widget.onListChanged(_tattoos);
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
            Text('Tổng cộng: ${_tattoos.length} hình xăm',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              onPressed: () => _showItemDialog(),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (_tattoos.isEmpty)
          const Center(
              child: Text('Chưa có thông tin hình xăm nào được thêm.')),
        ..._tattoos.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return ListTile(
            title: Text(item.noiDungXam),
            subtitle:
                Text('Vị trí: ${item.viTri} | Kích thước: ${item.kichThuoc}'),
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
