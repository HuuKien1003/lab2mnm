import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/calculator_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const AdvancedCalculatorApp());
}

class AdvancedCalculatorApp extends StatelessWidget {
  const AdvancedCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CalculatorProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()), // Thêm SettingsProvider
      ],
      // Dùng Consumer để lắng nghe ThemeMode thay đổi
      child: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Advanced Calculator',
            // Cấu hình màu sắc theo đề bài (Tùy chọn nâng cao)
            theme: ThemeData.light().copyWith(
              primaryColor: const Color(0xFF1E1E1E),
              scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: const Color(0xFF121212),
              scaffoldBackgroundColor: const Color(0xFF121212),
            ),
            themeMode: settings.themeMode, // Giao diện tự động thay đổi tại đây
            home: const CalculatorScreen(),
          );
        },
      ),
    );
  }
}