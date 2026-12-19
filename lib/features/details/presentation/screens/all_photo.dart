import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_grid.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_header.dart';
import 'package:explore_egypt/features/details/presentation/widget/photo_gallery_main_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PhotoGalleryScreen extends StatelessWidget {
  const PhotoGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PhotoGalleryHeader(),
              Gap(18.h),
              const PhotoGalleryMainCard(),
              Gap(20.h),
              const PhotoGalleryGrid(),
              Gap(20.h),
            ],
          ),
        ),
      ),
    );
  }
}
