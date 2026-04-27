import 'package:flutter/material.dart';
// import 'package:liquid_glass_ui/liquid_glass_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_generater/core/widget/scaffold_glass.dart';
import 'package:qr_generater/features/home/view/widget/succes_home.dart';

import '../viewmodel/home_cubit.dart';
import '../viewmodel/home_state.dart';
import '../repository/home_repository.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(HomeRepository())..fetchHome(),
      child: SafeArea(
        bottom: false,
        child: LiquidGlassScaffold(
          appBarTitle: 'Liquid Glass Demo',
          glassAlpha: 25,
          blurSigma: 12,
          background: Theme.of(context).brightness == Brightness.dark
              ? Image.asset('assets/image/Untitled.png', fit: BoxFit.cover)
              : Image.asset(
                  'assets/image/Untitledliaght.png',
                  fit: BoxFit.cover,
                ),
          body: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              switch (state.status) {
                case HomeStatus.loading:
                  return const Center(child: CircularProgressIndicator());
                case HomeStatus.success:
                  return successHome(context, context.read<HomeCubit>());
                case HomeStatus.failure:
                  return Center(child: Text('Error: ${state.error}'));
                case HomeStatus.initial:
                  return const Center(child: Text('Idle'));
              }
            },
          ),
        ),
      ),
    );
  }
}
