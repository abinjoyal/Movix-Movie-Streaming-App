import 'package:flutter/material.dart';
import '../../../../core/colors/app_colors.dart';

/// Smooth, circular loading spinner styled with the Movix red brand color.
class SplashLoader extends StatelessWidget {
  final double size;
  final double strokeWidth;

  const SplashLoader({
    super.key,
    this.size = 28.0,
    this.strokeWidth = 2.5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryRed),
        strokeCap: StrokeCap.round,
      ),
    );
  }
}

