// ignore_for_file: deprecated_member_use, file_names

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/screen/onboarding_screen.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/widget/explore_egypt_logo.dart';
import 'package:explore_egypt/features/auth/language/presentation/widget/language_continue_button.dart';
import 'package:explore_egypt/features/auth/language/presentation/widget/language_options_list.dart';
import 'package:explore_egypt/features/auth/language/presentation/widget/language_selection_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguageOption {
  english('en'),
  arabic('ar');

  final String code;

  const AppLanguageOption(this.code);
}

class LanguageSelectionScope extends InheritedWidget {
  const LanguageSelectionScope({
    super.key,
    required this.selectedLanguage,
    required this.onSelectLanguage,
    required this.onContinue,
    required super.child,
  });

  final AppLanguageOption selectedLanguage;
  final ValueChanged<AppLanguageOption> onSelectLanguage;
  final VoidCallback onContinue;

  static LanguageSelectionScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<LanguageSelectionScope>();
    assert(scope != null, 'No LanguageSelectionScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(LanguageSelectionScope oldWidget) {
    return selectedLanguage != oldWidget.selectedLanguage ||
        onSelectLanguage != oldWidget.onSelectLanguage ||
        onContinue != oldWidget.onContinue;
  }
}

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key, this.onLocaleChange});

  final ValueChanged<Locale>? onLocaleChange;

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  AppLanguageOption _selectedLanguage = AppLanguageOption.english;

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

    widget.onLocaleChange?.call(Locale(language.code));

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('app_language', language.code);
    } catch (e) {
      debugPrint('Language save error: $e');
    }
  }

  void _onContinuePressed() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return LanguageSelectionScope(
      selectedLanguage: _selectedLanguage,
      onSelectLanguage: _onLanguageSelected,
      onContinue: _onContinuePressed,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                Gap(24.h),
                const ExploreEgyptLogo(),
                const Spacer(flex: 2),
                const LanguageSelectionHeader(),
                Gap(32.h),
                const LanguageOptionsList(),
                const Spacer(flex: 3),
                const LanguageContinueButton(),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
