import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_generater/core/responsive.dart';
import 'package:qr_generater/core/widget/box_glass.dart';
import 'package:qr_generater/core/widget/button_glass.dart';
import 'package:qr_generater/core/widget/text_fiald_glass.dart';
import 'package:qr_generater/features/home/viewmodel/home_cubit.dart';
import 'package:qr_generater/features/home/viewmodel/home_state.dart';

Widget successHome(BuildContext context, HomeCubit cubit) {
  return BlocBuilder<HomeCubit, HomeState>(
    builder: (context, state) {
      return SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 5.h),
                boxGlass(
                  Column(
                    spacing: 10.h,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: QrImageView(
                          data: state.qrText.isEmpty
                              ? 'Default Text'
                              : state.qrText,
                          version: QrVersions.auto,
                          size: 240.r,
                          gapless: false,
                          embeddedImageStyle: QrEmbeddedImageStyle(
                            size: Size(40.w, 40.h),
                          ),
                        ),
                      ),
                      Row(
                        spacing: 10.w,
                        children: [
                          buttonGlass(
                            child: Text(
                              'Download',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            width: 220.w,
                            onPressed: () => cubit.updateQrText(),
                          ),
                          buttonGlass(
                            child: Center(
                              child: Icon(
                                Icons.share,
                                color: Colors.white,
                                size: 30.r,
                              ),
                            ),
                            width: 55.w,
                            onPressed: () => cubit.updateQrText(),
                          ),
                        ],
                      ),
                    ],
                  ),
                  context,
                ),
                SizedBox(height: 5.h),
                boxGlass(
                  Column(
                    children: [
                      CustomTextField(
                        controller: cubit.qrController,
                        labelText: 'Enter text or url',
                        hintText: ' Enter text to change QR-code',
                        width: 300.w,
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          buttonGlass(
                            child: Text(
                              'Generate QR Code',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            width: 210.w,
                            onPressed: () => cubit.updateQrText(),
                          ),
                          SizedBox(
                            width: 10.w,
                          ), // بديل للـ spacing إذا لم تكن مدعومة في نسختك
                          buttonGlass(
                            child: Icon(
                              Icons.dashboard_customize,
                              color: Colors.white,
                              size: 30.r,
                            ),
                            width: 55.w,
                            onPressed: () => cubit.updateQrText(),
                          ),
                        ],
                      ),
                    ],
                  ),
                  context,
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
