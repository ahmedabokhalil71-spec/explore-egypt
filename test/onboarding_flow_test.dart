// ignore_for_file: deprecated_member_use

import 'package:explore_egypt/core/constants/app_prefs_keys.dart';
import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/core/theme/app_theme.dart';
import 'package:explore_egypt/features/auth/language/presentation/screen/Languageselectionscreen.dart';
import 'package:explore_egypt/features/auth/login/data/repositories/login_repository_impl.dart';
import 'package:explore_egypt/features/auth/login/domain/usecases/login_usecase.dart';
import 'package:explore_egypt/features/auth/onboarding/presentation/screen/onboarding_screen.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';
import 'package:explore_egypt/features/auth/splash/presentation/screen/splachscreen.dart';
import 'package:explore_egypt/features/auth/welcome/presentation/screen/welcome_screen.dart';
import 'package:explore_egypt/features/home/presentation/screen/homescreen.dart';
import 'package:explore_egypt/features/home/presentation/widget/home_bottom_nav_bar.dart';
import 'package:explore_egypt/features/profile/presentation/screens/profile_screen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _buildTestApp(Widget home) {
  AppColors.setLightMode(false);
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (context, child) => AppSettingsScope(
      locale: const Locale('en'),
      themeMode: ThemeMode.dark,
      onLocaleChange: (_) async {},
      onThemeModeChange: (_) async {},
      child: MaterialApp(
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: home,
      ),
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    HomeBottomNavBar.reset();
  });

  testWidgets(
    'First launch navigates from SplashScreen to LanguageSelectionScreen',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildTestApp(
          SplashScreen(
            splashDuration: const Duration(milliseconds: 500),
            onLocaleChange: (_) {},
            hasCompletedOnboarding: false,
            isLoggedIn: false,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.byType(LanguageSelectionScreen), findsOneWidget);
      expect(find.byType(WelcomeScreen), findsNothing);
    },
  );

  testWidgets(
    'Repeat launch when logged out navigates from SplashScreen directly to WelcomeScreen',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildTestApp(
          SplashScreen(
            splashDuration: const Duration(milliseconds: 500),
            onLocaleChange: (_) {},
            hasCompletedOnboarding: true,
            isLoggedIn: false,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.byType(WelcomeScreen), findsOneWidget);
      expect(find.byType(LanguageSelectionScreen), findsNothing);
      expect(find.byType(OnboardingScreen), findsNothing);
    },
  );

  testWidgets(
    'Logged-in launch navigates from SplashScreen directly to HomeScreen',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        _buildTestApp(
          SplashScreen(
            splashDuration: const Duration(milliseconds: 500),
            onLocaleChange: (_) {},
            hasCompletedOnboarding: true,
            isLoggedIn: true,
          ),
        ),
      );

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(WelcomeScreen), findsNothing);
      expect(find.byType(LanguageSelectionScreen), findsNothing);
    },
  );

  testWidgets('Skipping onboarding persists flag and opens WelcomeScreen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_buildTestApp(const OnboardingScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(AppPrefsKeys.hasCompletedOnboarding), isTrue);
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });

  testWidgets(
    'Completing onboarding via Get Started persists flag and opens WelcomeScreen',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(_buildTestApp(const OnboardingScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool(AppPrefsKeys.hasCompletedOnboarding), isTrue);
      expect(find.byType(WelcomeScreen), findsOneWidget);
    },
  );

  test('Login saves a persistent session that can be loaded on next launch', () async {
    final localDataSource = RegisterLocalDataSourceImpl();
    await localDataSource.saveAccount(
      id: 1,
      name: 'Ahmed',
      email: 'ahmed@example.com',
      password: 'password123',
    );

    expect(await localDataSource.getCurrentSession(), isNull);

    final loginRepo = LoginRepositoryImpl(localDataSource);
    final result = await loginRepo.login(
      const LoginParams(email: 'ahmed@example.com', password: 'password123'),
    );

    expect(result.isRight(), isTrue);
    final savedSession = await localDataSource.getCurrentSession();
    expect(savedSession, isNotNull);
    expect(savedSession!.email, 'ahmed@example.com');
    expect(savedSession.token, isNotEmpty);
  });

  testWidgets(
    'Logout clears session, resets bottom nav, and returns to WelcomeScreen',
    (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final localDataSource = RegisterLocalDataSourceImpl();
      await localDataSource.saveSession(
        const LocalSession(
          token: 'local_token_123',
          userId: 1,
          name: 'Ahmed',
          email: 'ahmed@example.com',
        ),
      );
      HomeBottomNavBar.selectTab(3);

      await tester.pumpWidget(_buildTestApp(const SettingsView()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Log Out'));
      await tester.pumpAndSettle();

      expect(await localDataSource.getCurrentSession(), isNull);
      expect(HomeBottomNavBar.currentIndex.value, 0);
      expect(find.byType(WelcomeScreen), findsOneWidget);
    },
  );
}
