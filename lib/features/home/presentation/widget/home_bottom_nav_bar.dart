import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/map/presentation/screens/map_screen.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:explore_egypt/features/recommended/presentation/screens/recommended_screeen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {},
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.home_filled,
                      color: AppColors.primary,
                      size: 20.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.navHome,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => SearchResultsView(
                        query: '',
                        onBack: () => Navigator.of(context).maybePop(),
                        onDestinationTap: (item) {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => item.id == 'karnak'
                                  ? const KarnakDetailsScreen()
                                  : DestinationDetailsScreen(
                                      destinationId: item.id,
                                      title: item.titleBuilder(l10n),
                                      location: item.cityBuilder(l10n),
                                      category: item.categoryLabelBuilder(l10n),
                                      rating: item.rating,
                                      imageUrl: item.imageUrl,
                                    ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.explore_outlined,
                      color: AppColors.textSecondary,
                      size: 20.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.navExplore,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const MapScreen()),
                ),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.map_outlined,
                      color: AppColors.textSecondary,
                      size: 20.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.navMap,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SettingsView(
                      onBack: () => Navigator.of(context).maybePop(),
                      onItemTap: (type) {
                        if (type == SettingsSectionType.languageAndAppearance) {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  const LanguageAppearanceSettingsView(),
                            ),
                          );
                          return;
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.settingsTitle)),
                        );
                      },
                      onLogout: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                ),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.person_outline,
                      color: AppColors.textSecondary,
                      size: 20.sp,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      l10n.navProfile,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
