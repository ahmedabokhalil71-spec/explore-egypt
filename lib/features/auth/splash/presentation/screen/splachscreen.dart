// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/language/presentation/screen/Languageselectionscreen.dart';
import 'package:explore_egypt/features/auth/splash/presentation/widget/splash_brand_header.dart';
import 'package:explore_egypt/features/auth/splash/presentation/widget/splash_hero_image.dart';
import 'package:explore_egypt/features/auth/splash/presentation/widget/splash_loading_footer.dart';
import 'package:explore_egypt/features/auth/splash/presentation/widget/splash_top_badge.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/screen/welcome_screen.dart';
import 'package:explore_egypt/features/home/presentation/screen/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SplashScope extends InheritedWidget {
  const SplashScope({
    super.key,
    required this.progressAnimation,
    required super.child,
  });

  final Animation<double> progressAnimation;

  static SplashScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SplashScope>();
    assert(scope != null, 'No SplashScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(SplashScope oldWidget) {
    return progressAnimation != oldWidget.progressAnimation;
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.splashDuration = const Duration(seconds: 4),
    required this.onLocaleChange,
    this.hasCompletedOnboarding = false,
    this.isLoggedIn = false,
  });

  final Duration splashDuration;
  final ValueChanged<Locale> onLocaleChange;
  final bool hasCompletedOnboarding;
  final bool isLoggedIn;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressController;
  late final Animation<double> _progressAnimation;

  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    final int totalMs = widget.splashDuration.inMilliseconds;
    final int progressMs = totalMs > 400 ? totalMs - 350 : totalMs;

    _progressController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: progressMs),
    );

    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOutCubic,
    );

    _progressController.forward();

    _navigationTimer = Timer(widget.splashDuration, _goToNextScreen);
  }

  void _goToNextScreen() {
    if (!mounted) return;

    final Widget nextScreen;
    if (widget.isLoggedIn) {
      nextScreen = const HomeScreen();
    } else if (widget.hasCompletedOnboarding) {
      nextScreen = const WelcomeScreen();
    } else {
      nextScreen = LanguageSelectionScreen(
        onLocaleChange: widget.onLocaleChange,
      );
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => nextScreen,
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    return SplashScope(
      progressAnimation: _progressAnimation,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                Gap(18.h),
                const SplashTopBadge(),
                Gap(18.h),
                const SplashBrandHeader(),
                Gap(20.h),
                const Expanded(child: SplashHeroImage()),
                Gap(22.h),
                const SplashLoadingFooter(),
                Gap(16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
