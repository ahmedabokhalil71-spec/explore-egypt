// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_prefs_keys.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/screen/welcome_screen.dart';
import 'package:explore_egypt/features/auth/register/presentation/widget/onboarding_action_buttons.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/widget/onboarding_page_indicator.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/widget/onboarding_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScope extends InheritedWidget {
  const OnboardingScope({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    required this.onNext,
    required this.onSkip,
    required super.child,
  });

  final PageController pageController;
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  static OnboardingScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<OnboardingScope>();
    assert(scope != null, 'No OnboardingScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(OnboardingScope oldWidget) {
    return pageController != oldWidget.pageController ||
        currentPage != oldWidget.currentPage ||
        totalPages != oldWidget.totalPages ||
        onPageChanged != oldWidget.onPageChanged ||
        onNext != oldWidget.onNext ||
        onSkip != oldWidget.onSkip;
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const int _totalPages = 2;

  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isCompletingOnboarding = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _onNextPressed() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _onGetStarted();
    }
  }

  Future<void> _onGetStarted() async {
    if (_isCompletingOnboarding) return;
    _isCompletingOnboarding = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppPrefsKeys.hasCompletedOnboarding, true);
    } catch (e) {
      debugPrint('Onboarding status save error: $e');
    }

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return OnboardingScope(
      pageController: _pageController,
      currentPage: _currentPage,
      totalPages: _totalPages,
      onPageChanged: _onPageChanged,
      onNext: _onNextPressed,
      onSkip: _onGetStarted,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 24.w,
              vertical: 16.h,
            ),
            child: Column(
              children: [
                const Expanded(child: OnboardingPageView()),
                const OnboardingPageIndicator(),
                Gap(32.h),
                const OnboardingActionButtons(),
                Gap(12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
