// import 'package:explore_egypt/core/theme/app_colors.dart';
// import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
// import 'package:explore_egypt/l10n/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';

// class RecommendedDestinationDetailsBody extends StatelessWidget {
//   const RecommendedDestinationDetailsBody({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
//     final textTheme = Theme.of(context).textTheme;
//     final scope = RecommendedDetailsScope.of(context);

//     return ListView(
//       padding: EdgeInsetsDirectional.all(20.r),
//       children: [
//         ClipRRect(
//           borderRadius: BorderRadius.circular(16.r),
//           child: SizedBox(
//             height: 220.h,
//             width: double.infinity,
//             child: Image.asset(
//               scope.imageUrl,
//               fit: BoxFit.cover,
//               errorBuilder: (_, _, _) => Container(
//                 color: AppColors.surfaceElevated,
//                 alignment: Alignment.center,
//                 child: Icon(
//                   Icons.image_not_supported_outlined,
//                   color: AppColors.primary,
//                   size: 26.sp,
//                 ),
//               ),
//             ),
//           ),
//         ),
//         Gap(18.h),
//         Text(
//           scope.title,
//           style: textTheme.headlineSmall?.copyWith(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.bold,
//             fontFamily: 'Serif',
//           ),
//         ),
//         Gap(8.h),
//         Text(
//           scope.subtitle,
//           style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp),
//         ),
//         Gap(16.h),
//         Container(
//           padding: EdgeInsetsDirectional.symmetric(
//             horizontal: 14.w,
//             vertical: 12.h,
//           ),
//           decoration: BoxDecoration(
//             color: AppColors.surface,
//             borderRadius: BorderRadius.circular(14.r),
//             border: Border.all(color: AppColors.border),
//           ),
//           child: Row(
//             children: [
//               Icon(Icons.star_rounded, color: AppColors.primary, size: 20.sp),
//               Gap(8.w),
//               Text(
//                 '${l10n.ratingLabel}: ${scope.rating}',
//                 style: const TextStyle(
//                   color: AppColors.primaryLight,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
