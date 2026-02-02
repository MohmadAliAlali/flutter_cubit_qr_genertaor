import 'dart:math';
import 'package:flutter/widgets.dart';

class RS {
  // قيم افتراضية (1.0 تعني الحجم الأصلي بدون تغيير)
  static double scaleW = 1.0;
  static double scaleH = 1.0;
  static double scaleT = 1.0;

  /// دالة التهيئة: تستدعى مرة واحدة في الجذر (Root)
  static void init(BoxConstraints constraints, {Size designSize = const Size(375, 812)}) {
    // حماية: إذا كانت القيود غير صالحة (صفر أو لانهائية) نتجاهل التحديث
    if (constraints.maxWidth <= 0 || constraints.maxWidth.isInfinite || 
        constraints.maxHeight <= 0 || constraints.maxHeight.isInfinite) {
      return;
    }

    // حساب المعاملات
    scaleW = constraints.maxWidth / designSize.width;
    scaleH = constraints.maxHeight / designSize.height;

    // نستخدم أصغر معامل للخطوط والزوايا للحفاظ على التناسب
    scaleT = min(scaleW, scaleH);
  }
}

// الامتدادات لسهولة الاستخدام
extension ResponsiveNum on num {
  /// للعرض والمسافات الأفقية
  double get w => this * RS.scaleW;

  /// للارتفاع والمسافات الرأسية
  double get h => this * RS.scaleH;

  /// لحجم الخطوط (Font Size)
  double get sp => this * RS.scaleT;

  /// للزوايا (Radius) والحدود (Border)
  double get r => this * RS.scaleT;

  /// للأيقونات والعناصر المربعة (للحفاظ على الشكل الدائري)
  double get e => this * RS.scaleT;
}