// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/widget/explore_egypt_header_image.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/widget/explore_egypt_logo.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/widget/welcome_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Gap(24.h),
            const ExploreEgyptLogo(),
            const Spacer(flex: 1),
            const ExploreEgyptHeaderImage(),
            const Spacer(flex: 1),
            const WelcomeContent(),
          ],
        ),
      ),
    );
  }
}
