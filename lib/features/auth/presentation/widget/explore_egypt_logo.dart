// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ExploreEgyptLogo extends StatelessWidget {
  const ExploreEgyptLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(36.w, 26.h),
          painter: PyramidLogoPainter(color: AppColors.primary),
        ),
        Gap(8.h),
        Text(
          l10n.exploreEgypt,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.primary,
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 2.2,
          ),
        ),
      ],
    );
  }
}

class PyramidLogoPainter extends CustomPainter {
  const PyramidLogoPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width * 0.35, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant PyramidLogoPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
