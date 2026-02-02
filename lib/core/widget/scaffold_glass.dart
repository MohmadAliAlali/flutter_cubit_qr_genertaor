import 'package:flutter/material.dart';
import 'package:qr_generater/core/widget/app_bar.dart';

/// سكافولد زجاجي جاهز
class LiquidGlassScaffold extends StatelessWidget {
  const LiquidGlassScaffold({
    super.key,
    this.appBarTitle = '',
    this.appBarHeight = 120,
    this.glassColor,
    this.glassAlpha = 20, // 0-255
    this.blurSigma = 12,
    this.borderRadius = 14,
    this.borderWidth = 3,
    this.borderAlpha = 50,
    this.background, // أي widget (صورة، لون، خلفية متدرجة…)
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
  });

  final String appBarTitle;
  final double appBarHeight;
  final Color? glassColor; // لو null يأخذ tertiary من Theme
  final int glassAlpha;
  final double blurSigma;
  final double borderRadius;
  final double borderWidth;
  final int borderAlpha;
  final Widget? background;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    // final glassClr = (glassColor ?? theme.colorScheme.tertiary).withAlpha(
    //   glassAlpha.clamp(0, 255),
    // );

    return Scaffold(
      extendBodyBehindAppBar: true, // الخلفية خلف الـAppBar
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      body: Stack(
        children: [
          if (background != null) Positioned.fill(child: background!),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(255, 39, 0, 101), // اللون الأول (أعلى يسار)
                  Color.fromARGB(255, 108, 0, 141), // اللون الثاني (المنتصف)
                  Color.fromARGB(255, 39, 0, 101), // اللون الثالث (أسفل يمين)
                ],
                // اختياري: تحديد نقاط التوقف بدقة (0.0 للبداية، 0.5 للمنتصف، 1.0 للنهاية)
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          SafeArea(child: body),
        ],
      ),
      appBar: appBarTitle == '' ? null : glassAppBar(appBarTitle, context),
    );
  }
}
