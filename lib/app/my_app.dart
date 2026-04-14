// lib/app/my_app.dart

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart' as pv;
import 'package:realm/realm.dart';
import '../core/globals.dart';
import '../features/can_bo_management/application/can_bo_detail_form_notifier.dart';
import '../features/can_bo_management/presentation/pages/can_bo_detail_page.dart';
import '../data/models/02_unit_model.dart';
import '../features/can_bo_management/presentation/pages/cccd_scanner_page.dart';
import '../features/report/presentation/pages/report_export_page.dart';
import '../features/unit_management/presentation/pages/unit_list_page.dart';
import '../server/connection_state_notifier.dart';
import '../server/server_state_notifier.dart';

// -------------------------------------------------------------------
// I. WIDGET BỌC SERVER INITIATOR (Giữ nguyên)
// -------------------------------------------------------------------

class ServerInitializer extends ConsumerWidget {
  const ServerInitializer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isDesktop =
        Platform.isWindows || Platform.isMacOS || Platform.isLinux;

    if (isDesktop) {
      ref.read(serverStateProvider);
      globalContainer = ProviderContainer();
    } else {
      ref.read(connectionStateProvider);
    }
    return const MyApp();
  }
}

// -------------------------------------------------------------------
// II. WIDGET CHÍNH VÀ ROUTES (MyApp) 🌟 ĐÃ THÊM THEME MỚI 🌟
// -------------------------------------------------------------------

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Khai báo màu sắc chính (Tạo sự rõ ràng)
  static const Color primaryBlueLight = Color(0xFF4F8FCE);
  static const Color accentMint = Color(0xFF1DD1A1);
  static const Color errorRed = Color(0xFFEA2027);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quản Lý Chiến Sĩ',
      theme: ThemeData(
        useMaterial3: true,

        // 1. MÀU SẮC CHỦ ĐẠO
        // Sử dụng ColorScheme để định nghĩa màu sắc hiện đại
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlueLight,
          primary: primaryBlueLight,
          secondary: accentMint,
          error: errorRed,
          background: Colors.grey[50], // Nền ứng dụng sáng hơn
        ),

        // 2. TYPOGRAPHY (PHONG CHỮ)
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
          bodyMedium: TextStyle(fontSize: 14),
        ),

        // 3. APPBAR CHUNG
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBlueLight,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          elevation: 0, // Bỏ đổ bóng để trông hiện đại hơn
        ),

        // 4. INPUT FIELD (TEXTFIELD/TEXTFORMFIELD) CHUNG
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0), // Bo góc 10
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100], // Màu nền nhẹ cho Input
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
          labelStyle: const TextStyle(color: Colors.black54),
          hintStyle: TextStyle(color: Colors.grey[500]),
        ),

        // 5. CARD VÀ SHAPE CHUNG
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),

        // 6. BUTTON CHUNG
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlueLight,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          ),
        ),
      ),
      home: const AppHomeWrapper(),
      routes: {
        '/export_report': (context) => const ReportExportPage(),
        '/cccd_scanner': (context) => const CccdScannerPage(),
      },
    );
  }
}

// -------------------------------------------------------------------
// III. WIDGET QUẢN LÝ APPBAR VÀ MENU (AppHomeWrapper) (Giữ nguyên)
// -------------------------------------------------------------------

class AppHomeWrapper extends ConsumerWidget {
  const AppHomeWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isDesktop =
        Platform.isWindows || Platform.isMacOS || Platform.isLinux;

    final connectionState = ref.watch(connectionStateProvider);

    final bool isSearching = connectionState == 'SEARCHING';
    final bool isConnected =
        connectionState != null && connectionState != 'SEARCHING';

    final bool isServerRunning = ref.watch(serverStateProvider);

    Widget homeBody;

    if (isDesktop) {
      homeBody = const UnitListPage();
    } else {
      final UnitModel? defaultUnit = UnitModel(ObjectId(), 'N/A', 'N/A');

      homeBody = pv.ChangeNotifierProvider<CanBoDetailFormNotifier>(
        create: (_) => CanBoDetailFormNotifier(initialCanBo: null),
        child: CanBoDetailPage(canBo: null, unit: defaultUnit),
      );
    }

    // Áp dụng màu sắc mới cho Icon/TextButton
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản Lý Chiến Sĩ'),
        actions: [
          if (isDesktop)
            _ServerMenuButton(
              isRunning: isServerRunning,
              isSearching: false,
              onToggle: () {
                final serverNotifier = ref.read(serverStateProvider.notifier);
                if (isServerRunning) {
                  serverNotifier.stopServer();
                } else {
                  serverNotifier.startServer();
                }
              },
              isDesktop: true,
            )
          else
            _ServerMenuButton(
              isRunning: isConnected,
              isSearching: isSearching,
              onToggle: isSearching
                  ? () {}
                  : () {
                      final connectionNotifier =
                          ref.read(connectionStateProvider.notifier);
                      if (isConnected) {
                        connectionNotifier.disconnect();
                      } else {
                        connectionNotifier.connectToServer();
                      }
                    },
              isDesktop: false,
            ),
          const SizedBox(width: 16),
        ],
      ),
      body: homeBody,
    );
  }
}

// -------------------------------------------------------------------
// IV. WIDGET NÚT MENU RIÊNG (Helper Widget) 🌟 ĐÃ SỬA THẨM MỸ 🌟
// -------------------------------------------------------------------

class _ServerMenuButton extends StatelessWidget {
  final bool isRunning;
  final bool isSearching;
  final VoidCallback onToggle;
  final bool isDesktop;

  const _ServerMenuButton({
    required this.isRunning,
    this.isSearching = false,
    required this.onToggle,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    String labelText;
    Color iconColor;
    IconData iconData;

    if (isSearching) {
      labelText = 'ĐANG KẾT NỐI...';
      iconColor = Colors.orange;
      iconData = Icons.wifi_find;
    } else {
      if (isRunning) {
        labelText = isDesktop ? 'SERVER ĐANG CHẠY' : 'ĐÃ KẾT NỐI';
        iconColor = Colors.green;
        iconData = isDesktop ? Icons.cloud_done : Icons.link;
      } else {
        labelText = isDesktop ? 'SERVER ĐÃ DỪNG' : 'CHƯA KẾT NỐI';
        iconColor = Colors.red;
        iconData = isDesktop ? Icons.cloud_off : Icons.link_off;
      }
    }

    if (isDesktop && !isSearching) {
      iconData = isRunning ? Icons.cloud_done : Icons.cloud_off;
    }

    // Sử dụng TextButton.icon với màu sắc từ theme
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: TextButton.icon(
        onPressed: isSearching ? null : onToggle,
        label: Text(
          labelText,
          style: TextStyle(
            color: iconColor, // Giữ màu trạng thái
            fontWeight: FontWeight.bold,
            fontSize: 12, // Kích thước nhỏ hơn trên AppBar
          ),
        ),
        icon: isSearching
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                ),
              )
            : Icon(
                iconData,
                color: iconColor,
              ),
      ),
    );
  }
}
