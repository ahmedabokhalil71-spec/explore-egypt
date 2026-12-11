import 'dart:async';

import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/features/auth/presentation/screen/Languageselectionscreen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.splashDuration = const Duration(seconds: 4),
    required this.onLocaleChange,
  });

  final Duration splashDuration;
  final ValueChanged<Locale> onLocaleChange;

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

    _navigationTimer = Timer(widget.splashDuration, _goToLanguageSelection);
  }

  void _goToLanguageSelection() {
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) =>
            LanguageSelectionScreen(onLocaleChange: widget.onLocaleChange),
        transitionsBuilder: (_, animation, __, child) {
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
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              SizedBox(height: 18.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 46.w,
                    height: 1,
                    color: AppColors.primary.withValues(alpha: 0.55),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    l10n.splashEgypt,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontSize: 10.5.sp,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.4,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Container(
                    width: 46.w,
                    height: 1,
                    color: AppColors.primary.withValues(alpha: 0.55),
                  ),
                ],
              ),

              SizedBox(height: 18.h),

              CustomPaint(
                size: Size(38.w, 28.h),
                painter: SplashPyramidPainter(color: AppColors.primary),
              ),

              SizedBox(height: 10.h),

              Text(
                l10n.splashAppName,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Georgia',
                  letterSpacing: 0.3,
                ),
              ),

              SizedBox(height: 4.h),

              Text(
                l10n.splashTagline,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontSize: 9.5.sp,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.0,
                ),
              ),

              SizedBox(height: 20.h),

              Expanded(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: screenHeight * 0.54),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18.r),
                      border: Border.all(
                        color: AppColors.border.withValues(alpha: 0.85),
                        width: 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1503177119275-0aa32b3a9368?q=80&w=1000&auto=format&fit=crop',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.surfaceElevated,
                              child: Icon(
                                Icons.change_history_rounded,
                                color: AppColors.primary,
                                size: 52.sp,
                              ),
                            );
                          },
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                AppColors.background.withValues(alpha: 0.72),
                                Colors.transparent,
                                AppColors.background.withValues(alpha: 0.35),
                              ],
                              stops: const [0.0, 0.45, 1.0],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 22.h),

              AnimatedBuilder(
                animation: _progressAnimation,
                builder: (context, _) {
                  return SizedBox(
                    width: 148.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.r),
                      child: LinearProgressIndicator(
                        value: _progressAnimation.value,
                        minHeight: 2.5.h,
                        backgroundColor: AppColors.surfaceElevated,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 10.h),

              Text(
                l10n.splashLoading,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 11.5.sp,
                  letterSpacing: 0.2,
                ),
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}

class SplashPyramidPainter extends CustomPainter {
  final Color color;

  SplashPyramidPainter({required this.color});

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
  bool shouldRepaint(covariant SplashPyramidPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
