import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:qr_generater/core/responsive.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final double width;
  final bool isError;
  // final Function onChnaged;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
    required this.width,
    // required this.onChnaged,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    // الألوان هنا ثابتة لضمان مظهر الـ Glassmorphism
    final Color baseColor = const Color(0xFF000000).withAlpha(50);
    final Color borderColor = isError
        ? Colors.redAccent.withAlpha(200)
        : Colors.white.withAlpha(30);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // تسمية الحقل الخارجية (اختيارية إذا كنت ستستخدم Label الداخلي)
        Padding(
          padding: EdgeInsets.only(left: 8.w, bottom: 8.h),
          child: Text(
            labelText,
            style: TextStyle(
              color: Colors.white.withAlpha(150),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(
          width: width.w,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                decoration: BoxDecoration(
                  color: baseColor,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: borderColor,
                    width: 1.5.w, // عرض أصغر يعطي مظهراً أنعم
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(20),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: TextField(
                  // onChanged: (val) => onChnaged(val),
                  controller: controller,
                  cursorColor: Colors.white,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp, // 30 كان كبيراً جداً بالنسبة لـ TextField
                  ),
                  decoration: InputDecoration(
                    // تم إزالة labelText من هنا لمنع التداخل مع النص الخارجي
                    hintText: hintText,
                    hintStyle: TextStyle(
                      color: Colors.white.withAlpha(60),
                      fontSize: 16.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15.h),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
