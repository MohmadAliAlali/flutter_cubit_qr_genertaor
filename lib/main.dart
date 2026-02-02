import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:qr_generater/core/responsive.dart';
import 'package:qr_generater/features/nav_bar/prisintation/view/navbar_page.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !bool.fromEnvironment('dart.vm.product'),
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      // إعدادات DevicePreview الضرورية
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      
      // --- هنا الحل الجذري ---
      builder: (context, child) {
        // نغلف التطبيق بـ LayoutBuilder واحد فقط
        return LayoutBuilder(
          builder: (context, constraints) {
            // تهيئة الحسابات بناءً على حجم "الشاشة الكاملة"
            RS.init(constraints, designSize: const Size(375, 812));
            
            // تمرير التطبيق لـ DevicePreview ليتم رسمه
            return DevicePreview.appBuilder(context, child);
          },
        );
      },
      // -----------------------

      home:  NavbarScreen(), // صفحة البداية
    );
  }
}
