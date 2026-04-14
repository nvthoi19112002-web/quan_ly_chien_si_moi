// lib/features/canbo/presentation/widgets/thong_tin_co_ban_tab_container.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart' as pv;

import '../../../general/presentation/widgets/thong_tin_co_ban_form.dart';
import '../../../health_info/presentation/widgets/suc_khoe_form_widget.dart';
import '../../application/can_bo_detail_form_notifier.dart'; // Sử dụng prefix pv

class ThongTinCoBanTabContainer extends StatelessWidget {
  const ThongTinCoBanTabContainer({super.key});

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
              // 1. Thông Tin Cơ Bản (Model 02: Các trường Primitive)
              // =================================================================
              const Text('1. Thông Tin Cá Nhân Cơ Bản',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              // Giả định ThongTinCoBanForm xử lý các trường Primitive và cập nhật Notifier
              ThongTinCoBanForm(
                  // Giả định các hàm cập nhật fields Primitive có sẵn trong Notifier
                  // Ví dụ: notifier.updateHoTen, notifier.updateNgaySinh
                  ),
              const Divider(height: 40, thickness: 2),

              // =================================================================
              // 2. M03: Thông Tin Sức Khỏe (1:1 - Simple Form)
              // =================================================================
              const Text('2. Thông Tin Sức Khỏe',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              SucKhoeFormWidget(
                initialData: notifier.thongTinSucKhoe,
                // Gọi setter trong Notifier chi tiết (sucKhoe là getter/setter của M03)
                onDataChanged: (data) => notifier.thongTinSucKhoe = data,
              ),
            ],
          ),
        );
      },
    );
  }
}
