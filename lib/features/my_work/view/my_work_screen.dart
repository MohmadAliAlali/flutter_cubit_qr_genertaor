import 'package:flutter/material.dart';
import 'package:qr_generater/core/widget/scaffold_glass.dart';

class MyWorkScreen extends StatelessWidget {
  const MyWorkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LiquidGlassScaffold(
      glassAlpha: 25,
      blurSigma: 12,
      background: Image.asset('assets/image/Untitled.png', fit: BoxFit.cover),
      body: Text(
        'My Work Screen',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
