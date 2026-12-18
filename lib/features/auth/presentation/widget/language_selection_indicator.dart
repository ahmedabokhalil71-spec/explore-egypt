// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageSelectionIndicator extends StatelessWidget {
  const LanguageSelectionIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Container(
      width: 22.r,
      height: 22.r,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.check, size: 14.sp, color: AppColors.black),
    );
  }
}
