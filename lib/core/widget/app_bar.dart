import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:qr_generater/core/responsive.dart';

PreferredSize glassAppBar(String title, BuildContext context) {
  final canPop = Navigator.of(context).canPop();
  // تحديد الارتفاع في متغير لتوحيده
  final double appBarHeight = 80.h;

  return PreferredSize(
    preferredSize: Size.fromHeight(appBarHeight),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16.w, sigmaY: 16.h),
          child: AppBar(
            // --- الإضافات الهامة هنا ---
            toolbarHeight: appBarHeight,
            centerTitle: true,
            automaticallyImplyLeading: false,
            // --------------------------
            backgroundColor: Colors.white.withAlpha(30),
            elevation: 0, // إزالة الظل للتأكد من مظهر الزجاج
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.r),
              side: BorderSide(color: Colors.white.withAlpha(50), width: 3.w),
            ),
            title: Container(
              height: appBarHeight,
              alignment: Alignment.center, // التوسط في منتصف المنتصف
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            leading: canPop
                ? Center(
                    // وضع زر العودة في سنتر الـ leading
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: _glassBackButton(context),
                    ),
                  )
                : null,
          ),
        ),
      ),
    ),
  );
}

/* زرّ عودة دائري زجاجي صغير */
Widget _glassBackButton(BuildContext context) {
  return InkWell(
    onTap: () => Navigator.of(context).maybePop(),
    borderRadius: BorderRadius.circular(20.r),
    child: Ink(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.2.w),
      ),
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 18.sp,
          color: Theme.of(context).colorScheme.tertiary,
        ),
      ),
    ),
  );
}
