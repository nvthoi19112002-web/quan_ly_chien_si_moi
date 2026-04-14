// lib/features/canbo/presentation/widgets/hanh_vi_xa_hoi_tab_container.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;

import '../../../habits/presentation/widgets/thoi_quen_form_widget.dart';
import '../../../social_media/presentation/widgets/mang_xa_hoi_list_widget.dart';
import '../../../tattoos/presentation/widgets/hinh_xam_list_widget.dart';
import '../../../violation_history/presentation/widgets/vi_pham_phap_luat_list_widget.dart';
import '../../application/can_bo_detail_form_notifier.dart'; // Sử dụng prefix pv

class HanhViXaHoiTabContainer extends StatelessWidget {
  const HanhViXaHoiTabContainer({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng pv.Consumer để lấy CanBoDetailFormNotifier
    return pv.Consumer<CanBoDetailFormNotifier>(
      builder: (context, notifier, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =================================================================
              // 1. M08: Thông Tin Thói Quen (1:1 - Simple Form)
              // =================================================================
              const Text('1. Thông Tin Thói Quen',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              ThongTinThoiQuenFormWidget(
                initialData: notifier.thongTinThoiQuen,
                // Gọi setter trong Notifier chi tiết (thoiQuen là getter/setter của M08)
                onDataChanged: (data) => notifier.thongTinThoiQuen = data,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 2. M05: Vi Phạm Pháp Luật (1:N - List Management)
              // =================================================================
              const Text('2. Lịch Sử Vi Phạm Pháp Luật',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              ViPhamPhapLuatListWidget(
                initialList: notifier.viPhamPhapLuatList ?? [],
                // Gọi setter trong Notifier chi tiết (viPhamPhapLuatList là getter/setter của M05)
                onListChanged: (list) => notifier.viPhamPhapLuatList = list,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 3. M10: Thông Tin Hình Xăm (1:N - List Management)
              // =================================================================
              const Text('3. Thông Tin Hình Xăm',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              HinhXamListWidget(
                initialList: notifier.thongTinHinhXam ?? [],
                // Gọi setter trong Notifier chi tiết (hinhXamList là getter/setter của M10)
                onListChanged: (list) => notifier.thongTinHinhXam = list,
              ),

              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 4. M11: Mạng Xã Hội (1:N - List Management)
              // =================================================================
              const Text('4. Thông Tin Mạng Xã Hội',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              MangXaHoiListWidget(
                initialList: notifier.mangXaHoi ?? [],
                // Gọi setter trong Notifier chi tiết (mangXaHoiList là getter/setter của M11)
                onListChanged: (list) => notifier.mangXaHoi = list,
              ),
            ],
          ),
        );
      },
    );
  }
}
