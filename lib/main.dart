import 'package:explore_egypt/core/constants/app_prefs_keys.dart';
import 'package:explore_egypt/core/services/service_locator.dart';
import 'package:explore_egypt/core/theme/app_theme.dart';
import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/features/auth/register/data/register/datasources/register_local_data_source.dart';
import 'package:explore_egypt/features/auth/splash/presentation/screen/splachscreen.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();

  final prefs = await SharedPreferences.getInstance();
  final savedLanguage = prefs.getString(AppPrefsKeys.appLanguage) ?? 'en';
  final initialLocale = savedLanguage == 'ar'
      ? const Locale('ar')
      : const Locale('en');
  final initialThemeMode = prefs.getString(AppPrefsKeys.appThemeMode) == 'light'
      ? ThemeMode.light
      : ThemeMode.dark;
  final hasCompletedOnboarding =
      prefs.getBool(AppPrefsKeys.hasCompletedOnboarding) ?? false;
  final currentSession =
      await sl<RegisterLocalDataSource>().getCurrentSession();
  final isLoggedIn = currentSession != null;

  runApp(
    MyApp(
      initialLocale: initialLocale,
      initialThemeMode: initialThemeMode,
      hasCompletedOnboarding: hasCompletedOnboarding,
      isLoggedIn: isLoggedIn,
    ),
  );
}

class MyApp extends StatefulWidget {
  final Locale initialLocale;
  final ThemeMode initialThemeMode;
  final bool hasCompletedOnboarding;
  final bool isLoggedIn;

  const MyApp({
    super.key,
    this.initialLocale = const Locale('en'),
    this.initialThemeMode = ThemeMode.dark,
    this.hasCompletedOnboarding = false,
    this.isLoggedIn = false,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _themeMode = widget.initialThemeMode;
    AppColors.setLightMode(_themeMode == ThemeMode.light);
  }

  Future<void> _changeLocale(Locale locale) async {
    if (_locale.languageCode == locale.languageCode) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppPrefsKeys.appLanguage, locale.languageCode);

    if (!mounted) return;
    setState(() {
      _locale = locale;
    });
  }

  Future<void> _changeThemeMode(ThemeMode themeMode) async {
    if (_themeMode == themeMode) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppPrefsKeys.appThemeMode, themeMode.name);

    if (!mounted) return;
    AppColors.setLightMode(themeMode == ThemeMode.light);
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    AppColors.setLightMode(_themeMode == ThemeMode.light);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return AppSettingsScope(
          locale: _locale,
          themeMode: _themeMode,
          onLocaleChange: _changeLocale,
          onThemeModeChange: _changeThemeMode,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Explore Egypt',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: _themeMode,
            locale: _locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: SplashScreen(
              onLocaleChange: _changeLocale,
              hasCompletedOnboarding: widget.hasCompletedOnboarding,
              isLoggedIn: widget.isLoggedIn,
            ),
          ),
        );
      },
    );
  }
}
