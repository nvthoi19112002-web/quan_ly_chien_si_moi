// lib/features/canbo/presentation/widgets/cong_viec_hoc_van_tab_container.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv; // Sử dụng prefix pv


import '../../../education/presentation/widgets/thong_tin_hoc_van_list_widget.dart';
import '../../../job_info/presentation/widgets/cong_viec_form_widget.dart';
import '../../../travel/presentation/widgets/di_nuoc_ngoai_list_widget.dart';
import '../../application/can_bo_detail_form_notifier.dart';

class CongViecHocVanTabContainer extends StatelessWidget {
  const CongViecHocVanTabContainer({super.key});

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
              // 1. M13: Thông Tin Công Việc (1:1 - Simple Form)
              // =================================================================
              const Text('1. Thông Tin Công Việc',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              ThongTinCongViecFormWidget(
                initialData: notifier.thongTinCongViec,
                // Gọi setter trong Notifier chi tiết (congViec là getter/setter của M13)
                onDataChanged: (data) => notifier.thongTinCongViec = data,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 2. M07: Học Vấn (1:N - List Management)
              // =================================================================
              const Text('2. Lịch Sử Học Vấn',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              ThongTinHocVanFormWidget(
                initialData: notifier.thongTinHocVan,
                // Gọi setter trong Notifier chi tiết (hocVanList là getter/setter của M07)
                onDataChanged: (data) => notifier.thongTinHocVan = data,
              ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 3. M12: Lịch Sử Đi Nước Ngoài (1:N - List Management)
              // =================================================================
              const Text('3. Lịch Sử Đi Nước Ngoài',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              DiNuocNgoaiListWidget(
                initialList: notifier.diNuocNgoaiList ?? [],
                // Gọi setter trong Notifier chi tiết (diNuocNgoaiList là getter/setter của M12)
                onListChanged: (list) => notifier.diNuocNgoaiList = list,
              ),
            ],
          ),
        );
      },
    );
  }
}
