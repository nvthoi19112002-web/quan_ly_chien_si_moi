// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/my_app.dart';
import 'core/di/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Khởi tạo hệ thống DI và các Services/Repositories
  setupLocator();

  // Nếu bạn đang dùng Riverpod, bạn phải bọc ứng dụng trong ProviderScope
  runApp(
    const ProviderScope(
      child: ServerInitializer(),
    ),
  );
}
