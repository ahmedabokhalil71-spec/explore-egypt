import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/widget/destination_about_section.dart';
import 'package:explore_egypt/features/details/presentation/widget/destination_actions_bar.dart';
import 'package:explore_egypt/features/details/presentation/widget/destination_header_section.dart';
import 'package:explore_egypt/features/details/presentation/widget/destination_hero_section.dart';
import 'package:explore_egypt/features/details/presentation/widget/destination_info_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class DestinationDetailsScreen extends StatelessWidget {
  const DestinationDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const DestinationHeroSection(),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 20.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const DestinationHeaderSection(),
                          Gap(22.h),
                          const DestinationAboutSection(),
                          Gap(22.h),
                          const DestinationInfoSection(),
                          Gap(24.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SafeArea(top: false, child: DestinationActionsBar()),
          ],
        ),
      ),
    );
  }
}

class KarnakDetailsScreen extends DestinationDetailsScreen {
  const KarnakDetailsScreen({super.key});
}
