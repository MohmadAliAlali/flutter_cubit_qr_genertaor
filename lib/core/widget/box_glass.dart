import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:qr_generater/core/responsive.dart';

PreferredSize boxGlass(Widget child, BuildContext context) {
  return PreferredSize(
    preferredSize: const Size.fromHeight(70),
    child: Padding(
      padding: const EdgeInsets.all(5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16.w, sigmaY: 16.h),
          child: Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(10),
              borderRadius: BorderRadius.circular(24.r),
              border: Border.all(color: Colors.white.withAlpha(50), width: 3.w),
            ),
            child: child,
          ),
        ),
      ),
    ),
  );
}
