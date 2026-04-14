// lib/features/unit_management/presentation/pages/unit_list_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm/realm.dart';

import '../../../../data/models/02_unit_model.dart';
import '../../../can_bo_management/presentation/pages/can_bo_list_page.dart';
import '../../application/unit_notifier.dart';
import '../../application/unit_providers.dart';
import '../widgets/add_unit_form_widget.dart';
import '../widgets/recursive_unit_tile.dart';

class UnitListPage extends ConsumerWidget {
  const UnitListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unitResults = ref.watch(unitNotifierProvider);
    final unitNotifier = ref.read(unitNotifierProvider.notifier);

    // 💡 Định nghĩa các hàm xử lý hành động

    // 🌟 Hàm Xử lý Thêm Đơn vị Con 🌟
    void handleAddChild(UnitModel unit) {
      _showAddUnitDialog(context, unitNotifier, parentUnit: unit);
    }

    // Hàm Xử lý Sửa Đơn vị
    void handleEditUnit(UnitModel unit) {
      _showEditUnitDialog(context, unit, unitNotifier);
    }

    // Hàm Xử lý Xoá Đơn vị
    void handleDeleteUnit(UnitModel unit) {
      _confirmDelete(context, unit, unitNotifier);
    }

    void handleSelectUnit(UnitModel unit) {
      // Điều hướng đến trang danh sách Cán Bộ, truyền unit.id
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) =>
              CanBoListPage(unit: unit), // 💡 Đảm bảo CanBoListPage nhận unitId
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh Sách Đơn Vị (Dạng Cây)'),
      ),
      body: unitResults == null
          ? const Center(child: CircularProgressIndicator())
          : _buildUnitList(context, unitResults, unitNotifier,
              // 🌟 Truyền các hàm xử lý xuống Widget con 🌟
              onEdit: handleEditUnit,
              onDelete: handleDeleteUnit,
              onAddChild: handleAddChild,
              onSelectUnit: handleSelectUnit),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            _showAddUnitDialog(context, unitNotifier, parentUnit: null),
        child: const Icon(Icons.add),
      ),
    );
  }

  // --- Widget Hiển Thị Danh Sách Cây (Thêm tham số hàm callback) ---
  Widget _buildUnitList(
    BuildContext context,
    RealmResults<UnitModel> allUnits,
    UnitNotifier notifier, {
    required Function(UnitModel) onEdit,
    required Function(UnitModel) onDelete,
    required Function(UnitModel) onAddChild,
    required Function(UnitModel) onSelectUnit,
  }) {
    // Lọc đơn vị gốc (Root Units)
    final List<UnitModel> rootUnits = allUnits.where((unit) {
      return unit.parentUnit == null;
    }).toList();

    if (rootUnits.isEmpty) {
      return const Center(child: Text('Chưa có đơn vị nào. Hãy thêm mới!'));
    }

    return ListView.builder(
      itemCount: rootUnits.length,
      itemBuilder: (context, index) {
        final rootUnit = rootUnits[index];
        return RecursiveUnitTile(
          unit: rootUnit,
          depth: 0,
          onEdit: onEdit,
          onDelete: onDelete,
          onAddChild: onAddChild,
          onSelectUnit: onSelectUnit,
        );
      },
    );
  }

  // --- Dialog Thêm Đơn Vị Mới (Giữ nguyên) ---
  void _showAddUnitDialog(BuildContext context, UnitNotifier notifier,
      {UnitModel? parentUnit}) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Thêm Đơn Vị Mới'),
        content: AddUnitFormWidget(parentUnitId: parentUnit?.id),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        actions: const [],
      ),
    );
  }

  // --- Dialog Sửa Đơn Vị (MỚI) ---
  void _showEditUnitDialog(
      BuildContext context, UnitModel unit, UnitNotifier notifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sửa Đơn Vị'),
        // TODO: Cần tạo widget EditUnitFormWidget (tái sử dụng logic của AddUnitFormWidget)
        content: AddUnitFormWidget(
            unitToEdit: unit,
            parentUnitId: unit.parentUnit
                ?.id), // Giả định AddUnitFormWidget có thể xử lý việc sửa
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        actions: const [],
      ),
    );
  }

  // --- Xác nhận Xoá Đơn Vị (MỚI) ---
  void _confirmDelete(
      BuildContext context, UnitModel unit, UnitNotifier notifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xác nhận Xoá'),
        content: Text('Bạn có chắc chắn muốn xoá đơn vị "${unit.tenDonVi}"? '
            'Thao tác này sẽ xoá **tất cả đơn vị con** và **tất cả cán bộ** thuộc đơn vị này!'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text('Huỷ'),
          ),
          ElevatedButton(
            onPressed: () {
              // 🌟 GỌI HÀM XÓA TRONG NOTIFIER 🌟
              notifier.deleteUnit(unit);
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xoá', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
