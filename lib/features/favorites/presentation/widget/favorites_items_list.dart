import 'package:explore_egypt/core/constants/app_images.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class FavoritesItemsList extends StatelessWidget {
  const FavoritesItemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _FavoriteItemCard(
          title: 'معبد الكرنك',
          location: 'الأقصر، صعيد مصر',
          rating: '4.9',
          image: AppImages.karnak,
        ),
        _FavoriteItemCard(
          title: 'واحة سيوة',
          location: 'الصحراء الغربية',
          rating: '4.8',
          image: AppImages.siwa,
        ),
        _FavoriteItemCard(
          title: 'رحلة فلوكة نيلية في أسوان',
          location: 'أسوان، النيل',
          rating: '4.7',
          image: AppImages.nile,
        ),
      ],
    );
  }
}

class _FavoriteItemCard extends StatelessWidget {
  final String title;
  final String location;
  final String rating;
  final String image;

  const _FavoriteItemCard({
    required this.title,
    required this.location,
    required this.rating,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: AppColors.surfaceElevated,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                Icons.favorite,
                color: AppColors.primary,
                size: 18.sp,
              ),
            ),
          ),
          Gap(14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 14.5.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Serif',
                  ),
                ),
                Gap(3.h),
                Text(
                  location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 11.5.sp,
                  ),
                ),
                Gap(4.h),
                Row(
                  children: [
                    Icon(
                      Icons.star_rounded,
                      color: AppColors.primary,
                      size: 14.sp,
                    ),
                    Gap(4.w),
                    Text(
                      rating,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontSize: 11.5.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Gap(12.w),
          Container(
            width: 72.r,
            height: 72.r,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: AppColors.surfaceElevated,
                alignment: Alignment.center,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  color: AppColors.primary,
                  size: 26.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
