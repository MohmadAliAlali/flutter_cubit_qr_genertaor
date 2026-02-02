import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_generater/core/responsive.dart';
import 'package:qr_generater/features/nav_bar/prisintation/viewmodel/navbar_cubit.dart';

class NavItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final int selectedIndex;

  const NavItem({
    super.key,
    required this.icon,
    required this.index,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = index == selectedIndex;
    final borderRadius = BorderRadius.circular(35.r);

        return GestureDetector(
          onTap: () => context.read<NavbarCubit>().changeTab(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutBack,
            width: isSelected ? 160.w : 70.w,
            height: 70.h,
            margin: EdgeInsets.symmetric(horizontal: 5.w),
            child: ClipRRect(
              borderRadius: borderRadius,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4.w, sigmaY: 4.h),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  decoration: BoxDecoration(
                    borderRadius: borderRadius,
                    color: Colors.white.withAlpha(isSelected ? 4 : 1),
                    border: Border.all(
                      color: Colors.white.withAlpha(40),
                      width: 3.r,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.white.withAlpha(15),
                              blurRadius: 12.r,
                              spreadRadius: -2.r,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, size: 28.r, color: Colors.white70),
                ),
              ),
            ),
          ),
        );

  }
}
