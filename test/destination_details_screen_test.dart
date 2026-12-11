import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:explore_egypt/core/theme/app_theme.dart';
import 'package:explore_egypt/features/auth/presentation/screen/splachscreen.dart';
import 'package:explore_egypt/core/settings/app_settings_scope.dart';
import 'package:explore_egypt/features/details/presentation/screens/destination_details_screen.dart';
import 'package:explore_egypt/features/details/presentation/screens/all_photo.dart';
import 'package:explore_egypt/features/explore/presentation/screen/explore_destinations_screen.dart';
import 'package:explore_egypt/features/home/presentation/screen/homescreen.dart';
import 'package:explore_egypt/features/favorites/presentation/screens/favorites_screen.dart';
import 'package:explore_egypt/features/notifaction/presentation/screens/notifaction.dart';
import 'package:explore_egypt/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _appForLocale(
  Locale locale, {
  Widget? home,
  Future<void> Function(Locale locale)? onLocaleChange,
  Future<void> Function(ThemeMode themeMode)? onThemeModeChange,
  ThemeMode themeMode = ThemeMode.dark,
}) {
  AppColors.setLightMode(themeMode == ThemeMode.light);
  return ScreenUtilInit(
    designSize: const Size(375, 812),
    builder: (context, child) => AppSettingsScope(
      locale: locale,
      themeMode: themeMode,
      onLocaleChange: onLocaleChange ?? (_) async {},
      onThemeModeChange: onThemeModeChange ?? (_) async {},
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeMode,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        home: home ?? const KarnakDetailsScreen(),
      ),
    ),
  );
}

void main() {
  testWidgets('Light appearance reaches splash and home screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(
        const Locale('ar'),
        home: SplashScreen(
          splashDuration: Duration(days: 1),
          onLocaleChange: (_) {},
        ),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.pump();

    expect(AppColors.background, const Color(0xFFF5F3ED));
    expect(
      Theme.of(tester.element(find.byType(SplashScreen))).brightness,
      Brightness.light,
    );
    final splash = tester.widget<Scaffold>(
      find.descendant(
        of: find.byType(SplashScreen),
        matching: find.byType(Scaffold),
      ),
    );
    expect(splash.backgroundColor, AppColors.background);

    await tester.pumpWidget(
      _appForLocale(
        const Locale('ar'),
        home: const HomeScreen(),
        themeMode: ThemeMode.light,
      ),
    );
    await tester.pump();

    final home = tester.widget<Scaffold>(
      find
          .descendant(
            of: find.byType(HomeScreen),
            matching: find.byType(Scaffold),
          )
          .first,
    );
    expect(home.backgroundColor, AppColors.background);
  });

  testWidgets('Karnak details follows the selected app locale', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_appForLocale(const Locale('en')));
    await tester.pump();

    expect(find.text('Karnak Temple Complex'), findsOneWidget);
    expect(find.text('Opening hours'), findsOneWidget);
    expect(find.text('Plan a trip'), findsOneWidget);

    await tester.pumpWidget(_appForLocale(const Locale('ar')));
    await tester.pump();

    expect(find.text('مجمع معابد الكرنك'), findsOneWidget);
    expect(find.text('ساعات العمل'), findsOneWidget);
    expect(find.text('خطط رحلة'), findsOneWidget);
  });

  testWidgets('Karnak opens from the home recommendations', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(const Locale('ar'), home: const HomeScreen()),
    );
    await tester.pump();

    final karnakCard = find.text('مجمع معابد الكرنك').first;
    await tester.ensureVisible(karnakCard);
    await tester.tap(karnakCard);
    await tester.pumpAndSettle();

    expect(find.text('معلومات أساسية'), findsOneWidget);
  });

  testWidgets('Home notification button opens notifications', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(const Locale('ar'), home: const HomeScreen()),
    );
    await tester.pump();

    await tester.tap(find.byTooltip('الإشعارات'));
    await tester.pumpAndSettle();

    expect(find.byType(NotificationsScreen), findsOneWidget);
    expect(find.text('الإشعارات'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('Home favorites button opens favorites and returns', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(const Locale('ar'), home: const HomeScreen()),
    );
    await tester.pump();

    expect(find.byTooltip('الإشعارات'), findsOneWidget);
    await tester.tap(find.byTooltip('إضافة إلى المفضلة'));
    await tester.pumpAndSettle();

    expect(find.byType(FavoritesScreen), findsOneWidget);
    expect(find.text('المفضلة'), findsOneWidget);

    await tester.tap(find.byTooltip('رجوع'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('Account opens language and appearance settings from its menu', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    Locale? selectedLocale;
    ThemeMode? selectedThemeMode;
    await tester.pumpWidget(
      _appForLocale(
        const Locale('ar'),
        home: const HomeScreen(),
        onLocaleChange: (locale) async => selectedLocale = locale,
        onThemeModeChange: (themeMode) async => selectedThemeMode = themeMode,
      ),
    );
    await tester.pump();

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();

    expect(find.text('اللغة والمظهر'), findsOneWidget);
    expect(find.text('الإشعارات'), findsOneWidget);
    expect(find.text('الخصوصية'), findsOneWidget);

    await tester.tap(find.text('اللغة والمظهر'));
    await tester.pumpAndSettle();
    expect(find.text('اللغة'), findsOneWidget);
    expect(find.text('المظهر'), findsOneWidget);

    await tester.tap(find.text('اللغة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('الإنجليزية'));
    await tester.pumpAndSettle();
    expect(selectedLocale, const Locale('en'));

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(selectedThemeMode, ThemeMode.light);
  });

  testWidgets('Sharm opens in the same destination details layout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(const Locale('ar'), home: const HomeScreen()),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.explore_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('شرم الشيخ'));
    await tester.pumpAndSettle();

    expect(find.byType(DestinationDetailsScreen), findsOneWidget);
    expect(find.text('شرم الشيخ'), findsOneWidget);
    expect(find.text('شواطئ'), findsOneWidget);
    expect(find.text('عن الوجهة'), findsOneWidget);
    expect(find.text('6 صور'), findsOneWidget);
    expect(find.text('معلومات أساسية'), findsOneWidget);
    expect(find.text('ساعات العمل'), findsOneWidget);
    expect(find.text('تذكرة الدخول'), findsOneWidget);
    expect(find.text('تختلف حسب الوجهة'), findsNWidgets(4));
    expect(find.text('خطط رحلة'), findsOneWidget);
    expect(find.text('تفاصيل الوجهة'), findsNothing);
  });

  testWidgets('Sharm details fields are present from the destinations list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(
        const Locale('ar'),
        home: const ExploreDestinationsView(showBottomBar: false),
      ),
    );
    await tester.pump();

    await tester.tap(find.text('شرم الشيخ'));
    await tester.pumpAndSettle();

    expect(find.byType(DestinationDetailsScreen), findsOneWidget);
    expect(find.text('6 صور'), findsOneWidget);
    expect(find.text('معلومات أساسية'), findsOneWidget);
    expect(find.text('ساعات العمل'), findsOneWidget);
    expect(find.text('تذكرة الدخول'), findsOneWidget);
  });

  testWidgets('Sharm photo badge opens its own photo gallery', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _appForLocale(
        const Locale('ar'),
        home: const ExploreDestinationsView(showBottomBar: false),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('شرم الشيخ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('6 صور'));
    await tester.pumpAndSettle();

    final gallery = tester.widget<PhotoGalleryScreen>(
      find.byType(PhotoGalleryScreen),
    );
    expect(gallery.destinationTitle, 'شرم الشيخ');
    expect(gallery.galleryItems, hasLength(6));
    expect(
      gallery.galleryItems.map((item) => item.imageUrl),
      isNot(
        contains(
          'https://images.unsplash.com/photo-1568322445389-f64ac2515020?auto=format&fit=crop&w=800&q=80',
        ),
      ),
    );
    expect(find.text('معرض الصور'), findsOneWidget);
    expect(find.text('جميع الصور'), findsOneWidget);
  });
}
