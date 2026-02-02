import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_generater/features/home/view/home_page.dart';
import 'package:qr_generater/features/my_work/view/my_work_screen.dart';
import 'package:qr_generater/features/nav_bar/prisintation/viewmodel/navbar_cubit.dart';
import 'package:qr_generater/features/nav_bar/prisintation/view/wedgit/navbar_wid.dart';

class NavbarScreen extends StatelessWidget {
  NavbarScreen({super.key});

  final List<Widget> _screens = [HomePage(), MyWorkScreen(), Text('first')];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavbarCubit(),
      child: BlocBuilder<NavbarCubit, int>(
        builder: (context, index) {
          return Scaffold(
            extendBody: true,
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: _screens[index],
            ),
            bottomNavigationBar: const IOSLiquidNavBar(),
          );
        },
      ),
    );
  }
}
