// lib/features/canbo/presentation/pages/can_bo_detail_page.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as pv; // <--- Giữ nguyên Provider cũ

import '../../../../data/models/01_can_bo_model.dart';
import '../../../../data/models/02_unit_model.dart';
import '../../../../utils/address/address_service.dart';
import '../../../../utils/data_sender.dart';
import '../../../cccd/presentation/widgets/cccd_tab_container.dart';
import '../../../general/presentation/widgets/thong_tin_co_ban_form.dart';
import '../../application/can_bo_detail_form_notifier.dart';
import '../../application/can_bo_list_notifier.dart';
import '../../application/can_bo_providers.dart';
import '../widgets/thong_tin_bo_sung_tab.dart';
import 'cccd_scanner_page.dart';
import 'cong_viec_hoc_van_tab_container.dart';
import 'gia_dinh_tab_container.dart';
import 'hanh_vi_xa_hoi_tab_container.dart';
import 'lich_su_gia_dinh_dac_biet_form_widget.dart';

// CanBoDetailPage cần là ConsumerWidget để truy cập Riverpod Notifier khi lưu
class CanBoDetailPage extends ConsumerStatefulWidget {
  final CanBoModel? canBo; // null nếu là tạo mới
  final UnitModel? unit;

  const CanBoDetailPage({this.canBo, this.unit, super.key});

  @override
  ConsumerState<CanBoDetailPage> createState() => _CanBoDetailPageState();
}

class _CanBoDetailPageState extends ConsumerState<CanBoDetailPage> {
  late final bool isMobile;

  @override
  void initState() {
    super.initState();
    isMobile = Platform.isAndroid || Platform.isIOS;
    addressService.loadAddressData();
  }

  void _openCccdScanner(
      BuildContext scopedContext, CanBoDetailFormNotifier notifier) async {
    // BƯỚC 1: Điều hướng đến màn hình quét
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => const CccdScannerPage()),
    );

    if (result != null && result is Map<String, dynamic>) {
      await addressService.loadAddressData();
      // BƯỚC 2: CẬP NHẬT NOTIFIER VỚI DỮ LIỆU MỚI
      notifier.updateFromCccdScan(result);

      ScaffoldMessenger.of(scopedContext).showSnackBar(
        const SnackBar(content: Text('Đã nhận CCCD')),
      );
    } else {
      ScaffoldMessenger.of(scopedContext).showSnackBar(
        const SnackBar(
            content: Text('Quét CCCD bị hủy hoặc không có dữ liệu.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    //return pv.ChangeNotifierProvider(
    // Tối ưu hóa: Khởi tạo Notifier với canBo nếu có (cho chế độ Sửa)
    //create: (_) => CanBoDetailFormNotifier(initialCanBo: widget.canBo),
    final isSaving = ref.watch(isSavingProvider);
    return DefaultTabController(
      length: 7, // 6 Tab chính
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.canBo == null
              ? 'Thêm chiến sĩ Mới'
              : 'Sửa: ${widget.canBo!.hoTen}'),
          actions: [
            pv.Consumer<CanBoDetailFormNotifier>(
              builder: (context, detailNotifier, child) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0), // Tạo khoảng cách
                  child: Center(
                    child: ElevatedButton.icon(
                      // Sử dụng ElevatedButton.icon thay vì FloatingActionButton.extended
                      // để nút trông phù hợp hơn trong AppBar
                      onPressed: isSaving
                          ? null
                          : () => _saveChanges(context, ref,
                              detailNotifier), // Truyền ref Riverpod
                      icon: isSaving
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : const Icon(Icons.save, size: 20),
                      label: isSaving
                          ? const Text('Đang Gửi...')
                          : const Text('Lưu Thay Đổi'),
                      style: ElevatedButton.styleFrom(
                        // Tùy chỉnh màu sắc để nổi bật (tùy chọn)
                        backgroundColor:
                            Theme.of(context).colorScheme.secondary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
          bottom: const TabBar(
            isScrollable: true,
            labelColor: Colors.white,

            // Màu cho text của các tab không được chọn (trắng mờ)
            unselectedLabelColor:
                Colors.white70, // Colors.white.withOpacity(0.7)

            // Đảm bảo thanh trượt (indicator) có màu tương phản, ví dụ: màu xanh sáng/xanh ngọc
            indicatorColor: Colors.lightBlueAccent,
            tabs: [
              Tab(text: 'Cơ Bản'),
              Tab(text: 'Gia Đình'),
              Tab(text: 'Công Việc & Học Vấn'),
              Tab(text: 'Hành Vi & Xã Hội'),
              Tab(text: 'Lịch Sử Đặc Biệt'),
              Tab(text: 'CCCD'), // Tab mới cho Thông Tin CCCD
              Tab(text: 'Thông tin bổ sung'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Cơ Bản (BAO GỒM CCCD INPUT SECTION)
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Form Thông tin cơ bản
                    if (isMobile)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            pv.Consumer<CanBoDetailFormNotifier>(
                              // Lấy context chính xác
                              builder: (consumerContext, notifier, child) {
                                return FloatingActionButton.extended(
                                  heroTag: 'scanCccdBtn',
                                  onPressed: () => _openCccdScanner(
                                      consumerContext,
                                      notifier), // Truyền context & notifier
                                  label: const Text('Quét CCCD'),
                                  icon: const Icon(Icons.qr_code_scanner),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    const ThongTinCoBanForm(),
                  ],
                ),
              ),
            ),

            // Tab 2: Gia Đình
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: GiaDinhTabContainer(), // M15
            ),

            // Tab 3: Công Việc & Học Vấn
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: CongViecHocVanTabContainer(), // M15
            ),

            // Tab 4: Hành Vi & Xã Hội
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: HanhViXaHoiTabContainer(), // M15
            ),

            // Tab 5: Lịch Sử Đặc Biệt
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: LichSuGiaDinhDacBietFormWidget(), // M15
            ),
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: ThongTinCccdForm(), // M15
            ),
            const SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: ThongTinBoSungTab(), // M15
            ),
          ],
        ),
      ),
    );
  }

  // Hàm xử lý lưu (Giữ nguyên logic gọi Riverpod Notifier cấp cao)
  /// Hàm xử lý lưu: Thu thập dữ liệu, quyết định cơ chế lưu (Realm/Mạng) và điều hướng.
  Future<void> _saveChanges(BuildContext context, WidgetRef ref,
      CanBoDetailFormNotifier detailNotifier) async {
    // 🌟 KHAI BÁO VÀ KÍCH HOẠT TRẠNG THÁI LOADING 🌟
    final loadingNotifier = ref.read(isSavingProvider.notifier);
    loadingNotifier.state = true; // Bắt đầu Loading

    final CanBoModel canBoToSave = detailNotifier.toCanBoModel(widget.unit);
    final canBoListNotifier = ref.read(canBoListNotifierProvider.notifier);

    String successMessage = 'Đã lưu thông tin chiến sĩ thành công!';
    bool operationSuccess = false;

    // Đặt khối try-finally để đảm bảo loading luôn được tắt, ngay cả khi có lỗi.
    try {
      // --- LOGIC XỬ LÝ THEO NỀN TẢNG ---

      // 3. Xử lý cho Desktop (Lưu trực tiếp vào Realm)
      if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
        try {
          await canBoListNotifier.saveCanBoDetail(canBoToSave); // ⏳ Loading...
          operationSuccess = true;
          successMessage =
              'Đã lưu chiến sĩ "${canBoToSave.hoTen}" vào Realm cục bộ!';
        } catch (e) {
          successMessage = 'Lỗi khi lưu vào Realm: $e';
        }
      }
      // 4. Xử lý cho Mobile (Gửi qua mạng LAN)
      else if (Platform.isAndroid || Platform.isIOS) {
        if (widget.canBo != null) {
          operationSuccess = false;
          successMessage =
              '⚠️ Ứng dụng Mobile chỉ dùng để THÊM MỚI. Không được phép gửi yêu cầu cập nhật (Update) cho chiến sĩ đã tồn tại.';
        } else {
          // CHỈ CHO PHÉP GỬI NẾU LÀ TẠO MỚI
          final bool success = await sendDataToDesktop(
              canBoToSave, 'CanBoModel'); // ⏳ Loading...

          if (success) {
            operationSuccess = true;
            successMessage =
                'Gửi dữ liệu "${canBoToSave.hoTen}" đến Desktop Server thành công!';
          } else {
            successMessage =
                'Lỗi kết nối Server Desktop. Vui lòng kiểm tra Wi-Fi và Server.';
          }
          // *LƯU Ý: Đã di chuyển SnackBar thất bại xuống dưới khối try-finally
        }
      }

      // --- HIỂN THỊ KẾT QUẢ VÀ ĐIỀU HƯỚNG ---

      // Hiển thị thông báo (thành công hoặc thất bại)
      // Dùng mounted check trước khi dùng BuildContext sau một async gap
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(successMessage),
            backgroundColor: operationSuccess ? Colors.green : Colors.red,
          ),
        );
      }

      // Chỉ đóng trang nếu thao tác lưu/gửi thành công
      if (operationSuccess) {
        if (context.mounted) {
          if (!isMobile) {
            Navigator.of(context).pop();
          } else {
            // ignore: unused_result
            ref.refresh(canBoDetailFormNotifierProvider);
          }
        }
      }
    } finally {
      // 🌟 KẾT THÚC TRẠNG THÁI LOADING (LUÔN CHẠY) 🌟
      loadingNotifier.state = false;
    }
  }
}
