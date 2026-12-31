import 'package:explore_egypt/core/services/service_locator.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/screen/welcome_screen.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_bottom_nav_bar.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key});

  Future<void> _onLogout(BuildContext context) async {
    final localDataSource = sl.isRegistered<RegisterLocalDataSource>()
        ? sl<RegisterLocalDataSource>()
        : RegisterLocalDataSourceImpl();

    await localDataSource.clearSession();
    HomeBottomNavBar.reset();

    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => _onLogout(context),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.45)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout_rounded, color: AppColors.primary, size: 17.sp),
            Gap(8.w),
            Text(
              l10n.logoutButton,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryLight,
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
