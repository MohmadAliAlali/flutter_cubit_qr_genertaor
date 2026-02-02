import 'package:flutter/material.dart';
import 'package:qr_generater/core/responsive.dart';

Widget buttonGlass({
  required Widget child,
  required VoidCallback onPressed,
  double width = 310,
  double pv = 14,
  double ph = 24,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all(Colors.white.withAlpha(80)),
      // padding: WidgetStateProperty.all(
      //   EdgeInsets.symmetric(vertical: pv.h, horizontal: ph.w),
      // ),
      fixedSize: WidgetStateProperty.all(Size(width.w, 55.h)),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
          side: BorderSide(color: Colors.white.withAlpha(100), width: 1.5),
        ),
      ),
      elevation: WidgetStateProperty.all(0),
    ),
    child: child,
  );
}
