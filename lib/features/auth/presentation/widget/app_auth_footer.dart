import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/presentation/screen/registerscreen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// تأكد من استيراد ملف RegisterScreen الخاص بمشروعك
// import 'package:explore_egypt/features/auth/presentation/screens/register_screen.dart';

class AppAuthFooter extends StatelessWidget {
  const AppAuthFooter({super.key});

  void _onCreateAccount(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: RichText(
        text: TextSpan(
          style: textTheme.bodySmall?.copyWith(fontSize: 13.sp),
          children: [
            TextSpan(text: l10n.newToExploreEgypt),
            TextSpan(
              text: l10n.createAccount,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryLight,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => _onCreateAccount(context),
            ),
          ],
        ),
      ),
    );
  }
}
