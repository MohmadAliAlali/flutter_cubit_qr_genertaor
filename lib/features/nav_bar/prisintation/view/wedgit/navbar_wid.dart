import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_generater/core/responsive.dart';
import 'package:qr_generater/features/nav_bar/prisintation/viewmodel/navbar_cubit.dart';
import 'package:qr_generater/features/nav_bar/prisintation/view/wedgit/nav_item.dart';

class IOSLiquidNavBar extends StatelessWidget {
  const IOSLiquidNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.watch<NavbarCubit>().state;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 15.h),
        child: Container(
          height: 70.h,
          color: Colors.transparent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              NavItem(icon: Icons.person, index: 0, selectedIndex: current),
              NavItem(icon: Icons.home, index: 1, selectedIndex: current),
              NavItem(icon: Icons.settings, index: 2, selectedIndex: current),
            ],
          ),
        ),
      ),
    );
  }
}
