// lib/features/family_members/presentation/widgets/thanh_vien_gia_dinh_list_widget.dart

import 'package:flutter/material.dart';
import '../../../../data/models/04_thanh_vien_gia_dinh_model.dart';
import 'thanh_vien_gia_dinh_item_form.dart'; // Import form cá nhân

class ThanhVienGiaDinhListWidget extends StatefulWidget {
  // Nhận danh sách khởi tạo (khi ở chế độ Sửa)
  final List<ThanhVienGiaDinhModel> initialList;
  // Callback để gửi danh sách đã cập nhật lên CanBoDetailPage
  final ValueChanged<List<ThanhVienGiaDinhModel>> onListChanged;

  const ThanhVienGiaDinhListWidget({
    required this.initialList,
    required this.onListChanged,
    super.key,
  });

  @override
  State<ThanhVienGiaDinhListWidget> createState() =>
      _ThanhVienGiaDinhListWidgetState();
}

class _ThanhVienGiaDinhListWidgetState
    extends State<ThanhVienGiaDinhListWidget> {
  late List<ThanhVienGiaDinhModel> _members; // Trạng thái danh sách

  @override
  void initState() {
    super.initState();
    // Tạo một bản sao để sửa đổi (quan trọng khi làm việc với RealmResults/Managed Lists)
    _members = List.from(widget.initialList);
  }

  void _showMemberDialog(
      {ThanhVienGiaDinhModel? memberToEdit, int? index}) async {
    final newMember = await showDialog<ThanhVienGiaDinhModel>(
      context: context,
      builder: (ctx) => AlertDialog(
        title:
            Text(memberToEdit == null ? 'Thêm Thành Viên' : 'Sửa Thành Viên'),
        content: ThanhVienGiaDinhItemForm(initialData: memberToEdit),
      ),
    );

    if (newMember != null) {
      setState(() {
        if (memberToEdit == null) {
          // Thêm mới
          _members.add(newMember);
        } else {
          // Cập nhật
          _members[index!] = newMember;
        }
        // Gửi danh sách đã cập nhật lên CanBoDetailPage
        widget.onListChanged(_members);
      });
    }
  }

  void _deleteMember(int index) {
    setState(() {
      _members.removeAt(index);
      widget.onListChanged(_members);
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
            Text('Tổng cộng: ${_members.length} thành viên',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              icon: const Icon(Icons.add_box),
              onPressed: () => _showMemberDialog(),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Hiển thị danh sách các thành viên
        if (_members.isEmpty)
          const Center(
              child: Text('Chưa có thành viên gia đình nào được thêm.')),

        ..._members.asMap().entries.map((entry) {
          final index = entry.key;
          final member = entry.value;

          return ListTile(
            title: Text(member.hoTen),
            subtitle: Text(
                'Quan hệ: ${member.quanHe} | Ngày sinh: ${member.ngaySinh ?? 'N/A'}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () =>
                      _showMemberDialog(memberToEdit: member, index: index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 20),
                  onPressed: () => _deleteMember(index),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
