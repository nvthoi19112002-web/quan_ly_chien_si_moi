// lib/features/travel/presentation/widgets/di_nuoc_ngoai_list_widget.dart

import 'package:flutter/material.dart';
import '../../../../data/models/12_di_nuoc_ngoai_model.dart';
import 'di_nuoc_ngoai_item_form.dart'; // Import form cá nhân

class DiNuocNgoaiListWidget extends StatefulWidget {
  final List<DiNuocNgoaiModel> initialList;
  final ValueChanged<List<DiNuocNgoaiModel>> onListChanged;

  const DiNuocNgoaiListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  State<DiNuocNgoaiListWidget> createState() => _DiNuocNgoaiListWidgetState();
}

class _DiNuocNgoaiListWidgetState extends State<DiNuocNgoaiListWidget> {
  late List<DiNuocNgoaiModel> _travelHistory;

  @override
  void initState() {
    super.initState();
    _travelHistory = List.from(widget.initialList);
  }

  void _showItemDialog({DiNuocNgoaiModel? itemToEdit, int? index}) async {
    final newItem = await showDialog<DiNuocNgoaiModel>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(itemToEdit == null ? 'Thêm Chuyến Đi' : 'Sửa Chuyến Đi'),
        content: SizedBox(
          width: MediaQuery.of(ctx).size.width * 0.8,
          child: DiNuocNgoaiItemForm(initialData: itemToEdit),
        ),
      ),
    );

    if (newItem != null) {
      setState(() {
        if (itemToEdit == null) {
          _travelHistory.add(newItem);
        } else {
          _travelHistory[index!] = newItem;
        }
        widget.onListChanged(_travelHistory);
      });
    }
  }

  void _deleteItem(int index) {
    setState(() {
      _travelHistory.removeAt(index);
      widget.onListChanged(_travelHistory);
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
            Text('Tổng cộng: ${_travelHistory.length} chuyến đi',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              onPressed: () => _showItemDialog(),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (_travelHistory.isEmpty)
          const Center(
              child: Text('Chưa có thông tin đi nước ngoài nào được thêm.')),
        ..._travelHistory.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return ListTile(
            title: Text('${item.hoTen} (${item.quanHe}) - ${item.quocGia}'),
            subtitle:
                Text('Diện đi: ${item.dienDi} | Thời gian: ${item.thoiGianDi}'),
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
