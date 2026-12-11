import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/presentation/screen/onboarding_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguageOption {
  english('en'),
  arabic('ar');

  final String code;

  const AppLanguageOption(this.code);
}

class LanguageSelectionScreen extends StatefulWidget {
  final ValueChanged<Locale>? onLocaleChange;

  const LanguageSelectionScreen({super.key, this.onLocaleChange});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  AppLanguageOption _selectedLanguage = AppLanguageOption.english;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    final savedLanguage = prefs.getString('app_language') ?? 'en';

    final language = AppLanguageOption.values.firstWhere(
      (option) => option.code == savedLanguage,
      orElse: () => AppLanguageOption.english,
    );

    if (!mounted) return;

    setState(() {
      _selectedLanguage = language;
    });
  }

  Future<void> _onLanguageSelected(AppLanguageOption language) async {
    if (_selectedLanguage == language) return;

    setState(() {
      _selectedLanguage = language;
    });

    // Update application language immediately.
    widget.onLocaleChange?.call(Locale(language.code));

    // Save selected language.
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('app_language', language.code);
    } catch (e) {
      debugPrint('Language save error: $e');
    }
  }

  void _onContinuePressed() {
    if (_isSaving) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 24.h),

              Column(
                children: [
                  CustomPaint(
                    size: Size(36.w, 26.h),
                    painter: LanguagePyramidPainter(color: AppColors.primary),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    l10n.exploreEgypt,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.2,
                    ),
                  ),
                ],
              ),

              const Spacer(flex: 2),

              Text(
                l10n.languageScreenTitle,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Georgia',
                  letterSpacing: 0.3,
                ),
              ),

              SizedBox(height: 10.h),

              Text(
                l10n.languageScreenDescription,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 13.5.sp,
                  height: 1.5,
                ),
              ),

              SizedBox(height: 32.h),

              _LanguageOptionCard(
                title: l10n.languageEnglish,
                subtitle: l10n.languageEnglishSubtitle,
                isSelected: _selectedLanguage == AppLanguageOption.english,
                onTap: () {
                  _onLanguageSelected(AppLanguageOption.english);
                },
              ),

              SizedBox(height: 14.h),

              _LanguageOptionCard(
                title: l10n.languageArabic,
                subtitle: l10n.languageArabicSubtitle,
                isSelected: _selectedLanguage == AppLanguageOption.arabic,
                onTap: () {
                  _onLanguageSelected(AppLanguageOption.arabic);
                },
              ),

              const Spacer(flex: 3),

              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: _onContinuePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryLight,
                    foregroundColor: AppColors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    l10n.languageContinue,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOptionCard({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: isSelected
          ? AppColors.surface
          : AppColors.surfaceElevated.withValues(alpha: 0.72),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: BorderSide(
          color: isSelected ? AppColors.primaryLight : AppColors.border,
          width: isSelected ? 1.4 : 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              _SelectionIndicator(isSelected: isSelected),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectionIndicator extends StatelessWidget {
  final bool isSelected;

  const _SelectionIndicator({required this.isSelected});

  @override
  Widget build(BuildContext context) {
    if (isSelected) {
      return Container(
        width: 22.w,
        height: 22.w,
        decoration: const BoxDecoration(
          color: AppColors.primaryLight,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.check, size: 14.sp, color: AppColors.black),
      );
    }

    return Container(
      width: 22.w,
      height: 22.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.textSecondary.withValues(alpha: 0.55),
          width: 1.5,
        ),
      ),
    );
  }
}

class LanguagePyramidPainter extends CustomPainter {
  final Color color;

  LanguagePyramidPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width * 0.35, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant LanguagePyramidPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
