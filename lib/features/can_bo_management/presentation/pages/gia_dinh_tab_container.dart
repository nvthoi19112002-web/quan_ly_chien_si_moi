// lib/features/canbo/presentation/widgets/gia_dinh_tab_container.dart

import 'package:flutter/material.dart';

import 'package:provider/provider.dart' as pv;

import '../../../address_info/presentation/widgets/dia_chi_list_widget.dart';
import '../../../family_members/presentation/widgets/thanh_vien_gia_dinh_list_widget.dart';
import '../../../family_status/presentation/widgets/trang_thai_gia_dinh_form_widget.dart';
import '../../../spouse_children/presentation/widgets/vo_chong_con_cai_form_widget.dart';
import '../../application/can_bo_detail_form_notifier.dart';

class GiaDinhTabContainer extends StatelessWidget {
  const GiaDinhTabContainer({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Consumer hoặc Provider.of để lấy CanBoDetailFormNotifier
    return pv.Consumer<CanBoDetailFormNotifier>(
      builder: (context, notifier, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =================================================================
              // 1. M14: Vợ/Chồng/Con Cái (1:1)
              // =================================================================
              const Text('1. Tình trạng Hôn nhân & Con cái',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              VoChongConCaiFormWidget(
                initialData: notifier.voChongConCai,
                onDataChanged: (data) => notifier.voChongConCai = data,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 2. M09: Trạng Thái Gia Đình (1:1)
              // =================================================================
              const Text('2. Hoàn cảnh Gia đình (Của Cha/Mẹ)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              TrangThaiGiaDinhFormWidget(
                initialData: notifier.trangThaiGiaDinh,
                onDataChanged: (data) => notifier.trangThaiGiaDinh = data,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 3. M04: Thành Viên Gia Đình (1:N List)
              // =================================================================
              const Text('3. Danh sách Thành viên Gia đình',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              ThanhVienGiaDinhListWidget(
                initialList: notifier.thanhVienGiaDinhList,
                onListChanged: (list) => notifier.thanhVienGiaDinhList = list,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 4. M06: Địa Chỉ (1:N List)
              // =================================================================
              const Text('4. Địa Chỉ Cư Trú (Thường trú, Tạm trú)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              DiaChiListWidget(
                key: ValueKey(notifier.diaChiModel),
                initialList: notifier.diaChiModel ?? [],
                onListChanged: (list) => notifier.diaChiModel = list,
              ),
            ],
          ),
        );
      },
    );
  }
}
