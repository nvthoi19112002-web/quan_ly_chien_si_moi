// lib/features/unit_management/presentation/widgets/unit_dropdown_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/models/02_unit_model.dart';
import '../../application/unit_providers.dart';

class UnitDropdownWidget extends ConsumerWidget {
  final UnitModel? selectedUnit;
  final ValueChanged<UnitModel?> onChanged;

  const UnitDropdownWidget({
    required this.selectedUnit,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lắng nghe danh sách Units từ Provider
    final unitResults = ref.watch(unitNotifierProvider);

    if (unitResults == null) {
      return const Center(child: CircularProgressIndicator());
    }

    // Biến RealmResults thành List<DropdownMenuItem>
    final unitItems = unitResults.map((unit) {
      return DropdownMenuItem<UnitModel>(
        value: unit,
        child: Text(unit.tenDonVi),
      );
    }).toList();

    return DropdownButtonFormField<UnitModel>(
      initialValue: selectedUnit,
      decoration: const InputDecoration(labelText: 'Đơn Vị Công Tác'),
      items: unitItems,
      onChanged: onChanged,
      validator: (value) => value == null ? 'Vui lòng chọn đơn vị.' : null,
    );
  }
}
