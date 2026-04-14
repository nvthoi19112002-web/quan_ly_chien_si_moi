// lib/features/unit_management/presentation/widgets/recursive_unit_tile.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/models/02_unit_model.dart';

class RecursiveUnitTile extends ConsumerStatefulWidget {
  final UnitModel unit;
  final int depth;
  // 🌟 KHAI BÁO CÁC HÀM CALLBACK MỚI 🌟
  final Function(UnitModel) onEdit;
  final Function(UnitModel) onDelete;
  final Function(UnitModel) onAddChild;
  final Function(UnitModel) onSelectUnit;

  const RecursiveUnitTile({
    super.key,
    required this.unit,
    this.depth = 0,
    required this.onEdit,
    required this.onDelete,
    required this.onAddChild,
    required this.onSelectUnit,
  });
  @override
  ConsumerState<RecursiveUnitTile> createState() => _RecursiveUnitTileState();
}

class _RecursiveUnitTileState extends ConsumerState<RecursiveUnitTile> {
  bool _isExpanded = false; // 🌟 TRẠNG THÁI MỞ RỘNG/THU GỌN 🌟
  @override
  Widget build(BuildContext context) {
    // Giả định Backlink cho các Unit con có tên là 'childUnits'
    // Nếu bạn không có Backlink, bạn cần Repository.getUnitsByParent(unit.id)
    final childUnits =
        widget.unit.childUnits.toList(); // Giả định trường Backlink đã được gen
    final bool hasChildren = childUnits.isNotEmpty;
    IconData expansionIcon;
    if (!hasChildren) {
      expansionIcon =
          Icons.folder_open; // Nếu không có con, hiển thị thư mục mở
    } else {
      expansionIcon =
          _isExpanded ? Icons.folder_open : Icons.folder_shared; // Icon chỉ báo
    }

    return Column(
      children: [
        Container(
          // Dùng depth để tính toán thụt lề (indentation)
          margin:
              EdgeInsets.only(left: widget.depth * 16.0, top: 2.0, right: 8.0),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 1,
                  offset: const Offset(0, 1),
                )
              ]),
          child: ListTile(
            leading: Icon(expansionIcon,
                color: hasChildren ? Colors.blue : Colors.grey),
            title: Text(widget.unit.tenDonVi),
            subtitle: Text('Mã: ${widget.unit.maDonVi}'),

            // 🌟 Toggle trạng thái mở rộng khi nhấn vào item
            onTap: () {
              widget.onSelectUnit(widget.unit);
            },

            // Nút Hành động
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasChildren)
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      _isExpanded
                          ? Icons.keyboard_arrow_down
                          : Icons.keyboard_arrow_right,
                      size: 24,
                      color: Colors.grey.shade600,
                    ),
                    onPressed: () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                  ),
                const SizedBox(width: 8),
                // Nút Thêm Con (nếu được truyền)
                IconButton(
                  icon:
                      const Icon(Icons.add_circle_outline, color: Colors.green),
                  onPressed: () => widget.onAddChild(widget.unit),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => widget.onEdit(widget.unit),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => widget.onDelete(widget.unit),
                ),
                // Thêm icon mũi tên chỉ báo nếu có con và chưa mở
                if (hasChildren)
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_right,
                    size: 18,
                  ),
              ],
            ),
          ),
        ),

        // 🌟 HIỂN THỊ ĐỆ QUY CHỈ KHI ĐÃ MỞ RỘNG 🌟
        if (_isExpanded && hasChildren)
          ...childUnits.map((child) => RecursiveUnitTile(
                unit: child,
                depth: widget.depth + 1, // Tăng độ sâu
                onEdit: widget.onEdit,
                onDelete: widget.onDelete,
                onAddChild: widget.onAddChild,
                onSelectUnit: widget.onSelectUnit,
              )),
      ],
    );
  }
}
