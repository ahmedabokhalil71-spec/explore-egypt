// import 'package:explore_egypt/core/theme/app_colors.dart';
// import 'package:explore_egypt/features/categories/presentation/screens/categories_screen.dart';
// import 'package:explore_egypt/l10n/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CategoriesBottomNavBar extends StatelessWidget {
//   const CategoriesBottomNavBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
//     final scope = CategoriesScope.of(context);

//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         border: Border(top: BorderSide(color: AppColors.border)),
//       ),
//       child: BottomNavigationBar(
//         currentIndex: scope.currentBottomNavIndex,
//         onTap: scope.onBottomNavTap,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: AppColors.primary,
//         unselectedItemColor: AppColors.textSecondary,
//         selectedFontSize: 11.sp,
//         unselectedFontSize: 10.sp,
//         items: [
//           BottomNavigationBarItem(
//             icon: const Icon(Icons.home_outlined),
//             activeIcon: const Icon(Icons.home_rounded),
//             label: l10n.navHome,
//           ),
//           BottomNavigationBarItem(
//             icon: const Icon(Icons.explore_outlined),
//             activeIcon: const Icon(Icons.explore),
//             label: l10n.navExplore,
//           ),
//           BottomNavigationBarItem(
//             icon: const Icon(Icons.map_outlined),
//             activeIcon: const Icon(Icons.map),
//             label: l10n.navMap,
//           ),
//           BottomNavigationBarItem(
//             icon: const Icon(Icons.person_outline),
//             activeIcon: const Icon(Icons.person),
//             label: l10n.navProfile,
//           ),
//         ],
//       ),
//     );
//   }
// }
