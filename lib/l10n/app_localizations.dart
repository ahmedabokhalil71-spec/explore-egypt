import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @exploreEgypt.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE EGYPT'**
  String get exploreEgypt;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your email and password to continue.'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailHint;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @newToExploreEgypt.
  ///
  /// In en, this message translates to:
  /// **'New to Explore Egypt? '**
  String get newToExploreEgypt;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get emailRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get passwordRequired;

  /// No description provided for @welcomeToEgypt.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Egypt'**
  String get welcomeToEgypt;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your favorite landmarks, curate itineraries, and unlock bespoke travel guides.'**
  String get welcomeDescription;

  /// No description provided for @page1_title.
  ///
  /// In en, this message translates to:
  /// **'Discover the\nBeauty of Egypt'**
  String get page1_title;

  /// No description provided for @page1_description.
  ///
  /// In en, this message translates to:
  /// **'Uncover ancient monuments, sacred temples, and extraordinary destinations steeped in five millennia of wonder.'**
  String get page1_description;

  /// No description provided for @page2_title.
  ///
  /// In en, this message translates to:
  /// **'Explore, Plan and Enjoy'**
  String get page2_title;

  /// No description provided for @page2_description.
  ///
  /// In en, this message translates to:
  /// **'Plan personalized itineraries, discover curated Nile experiences, and enjoy unforgettable moments across Egypt.'**
  String get page2_description;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @splashEgypt.
  ///
  /// In en, this message translates to:
  /// **'EGYPT'**
  String get splashEgypt;

  /// No description provided for @splashAppName.
  ///
  /// In en, this message translates to:
  /// **'Explore Egypt'**
  String get splashAppName;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'TIMELESS JOURNEYS'**
  String get splashTagline;

  /// No description provided for @splashLoading.
  ///
  /// In en, this message translates to:
  /// **'Preparing your experience'**
  String get splashLoading;

  /// No description provided for @languageScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get languageScreenTitle;

  /// No description provided for @languageScreenDescription.
  ///
  /// In en, this message translates to:
  /// **'Select your preferred language to continue your Egyptian journey.'**
  String get languageScreenDescription;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageEnglishSubtitle.
  ///
  /// In en, this message translates to:
  /// **'English (International)'**
  String get languageEnglishSubtitle;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @languageArabicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabicSubtitle;

  /// No description provided for @languageContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get languageContinue;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Explore Egypt to plan and personalize your travels.'**
  String get registerSubtitle;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Amira Hassan'**
  String get fullNameHint;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get fullNameRequired;

  /// No description provided for @registerEmailHint.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get registerEmailHint;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get emailInvalid;

  /// No description provided for @createPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createPasswordHint;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get confirmPasswordHint;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @agreeTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the Terms and Conditions'**
  String get agreeTerms;

  /// No description provided for @agreeTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the Terms and Conditions first'**
  String get agreeTermsRequired;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address linked to your account and we will send you instructions to reset your password.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get backToLogin;

  /// No description provided for @resetPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password reset instructions sent to {email}'**
  String resetPasswordSuccess(String email);

  /// No description provided for @exploreTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore Destinations'**
  String get exploreTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cities, temples, beaches...'**
  String get searchHint;

  /// No description provided for @noDestinationsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching destinations found'**
  String get noDestinationsFound;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get categoryHistory;

  /// No description provided for @categoryBeaches.
  ///
  /// In en, this message translates to:
  /// **'Beaches'**
  String get categoryBeaches;

  /// No description provided for @categoryMuseums.
  ///
  /// In en, this message translates to:
  /// **'Museums'**
  String get categoryMuseums;

  /// No description provided for @categoryNature.
  ///
  /// In en, this message translates to:
  /// **'Nature'**
  String get categoryNature;

  /// No description provided for @destKarnakTitle.
  ///
  /// In en, this message translates to:
  /// **'Karnak Temple Complex'**
  String get destKarnakTitle;

  /// No description provided for @destKarnakLocation.
  ///
  /// In en, this message translates to:
  /// **'Luxor, Upper Egypt'**
  String get destKarnakLocation;

  /// No description provided for @destSharmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sharm El Sheikh'**
  String get destSharmTitle;

  /// No description provided for @destSharmLocation.
  ///
  /// In en, this message translates to:
  /// **'South Sinai, Red Sea'**
  String get destSharmLocation;

  /// No description provided for @destGemTitle.
  ///
  /// In en, this message translates to:
  /// **'Grand Egyptian Museum'**
  String get destGemTitle;

  /// No description provided for @destGemLocation.
  ///
  /// In en, this message translates to:
  /// **'Giza, Greater Cairo'**
  String get destGemLocation;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'GOOD MORNING'**
  String get goodMorning;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search Pyramids, Luxor, Nile...'**
  String get homeSearchHint;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @editorsPick.
  ///
  /// In en, this message translates to:
  /// **'Editor\'s Pick'**
  String get editorsPick;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @popularTrips.
  ///
  /// In en, this message translates to:
  /// **'Popular Trips'**
  String get popularTrips;

  /// No description provided for @gizaPlateau.
  ///
  /// In en, this message translates to:
  /// **'GIZA PLATEAU'**
  String get gizaPlateau;

  /// No description provided for @greatPyramids.
  ///
  /// In en, this message translates to:
  /// **'Great Pyramids & Sphinx'**
  String get greatPyramids;

  /// No description provided for @luxor.
  ///
  /// In en, this message translates to:
  /// **'Luxor'**
  String get luxor;

  /// No description provided for @matrouh.
  ///
  /// In en, this message translates to:
  /// **'Matrouh'**
  String get matrouh;

  /// No description provided for @siwaOasis.
  ///
  /// In en, this message translates to:
  /// **'Siwa Oasis'**
  String get siwaOasis;

  /// No description provided for @popularTripDuration.
  ///
  /// In en, this message translates to:
  /// **'3 DAYS • ASWAN TO LUXOR'**
  String get popularTripDuration;

  /// No description provided for @popularTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Royal Nile Felucca Voyage'**
  String get popularTripTitle;

  /// No description provided for @popularTripDescription.
  ///
  /// In en, this message translates to:
  /// **'Private guide & sunset dining'**
  String get popularTripDescription;

  /// No description provided for @mapPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get mapPlaceholder;

  /// No description provided for @profilePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profilePlaceholder;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @categoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore Egypt by experience'**
  String get categoriesSubtitle;

  /// No description provided for @categoryHistoricalSites.
  ///
  /// In en, this message translates to:
  /// **'Historical Sites'**
  String get categoryHistoricalSites;

  /// No description provided for @categoryAdventures.
  ///
  /// In en, this message translates to:
  /// **'Adventures'**
  String get categoryAdventures;

  /// No description provided for @categoryCities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get categoryCities;

  /// No description provided for @destinationsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} destinations'**
  String destinationsCount(int count);

  /// No description provided for @searchResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Results for \"{query}\"'**
  String searchResultsFor(String query);

  /// No description provided for @foundDestinationsCount.
  ///
  /// In en, this message translates to:
  /// **'Found {count} destinations'**
  String foundDestinationsCount(int count);

  /// No description provided for @filterButton.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterButton;

  /// No description provided for @sortTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated'**
  String get sortTopRated;

  /// No description provided for @sortNearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get sortNearest;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @emptyStateToggle.
  ///
  /// In en, this message translates to:
  /// **'Empty State'**
  String get emptyStateToggle;

  /// No description provided for @searchResultAswan.
  ///
  /// In en, this message translates to:
  /// **'Aswan'**
  String get searchResultAswan;

  /// No description provided for @searchResultAbuSimbel.
  ///
  /// In en, this message translates to:
  /// **'Abu Simbel Temples'**
  String get searchResultAbuSimbel;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get settingsAccount;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsLanguageAppearance.
  ///
  /// In en, this message translates to:
  /// **'Language & Appearance'**
  String get settingsLanguageAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @appearanceDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get appearanceDark;

  /// No description provided for @appearanceLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appearanceLight;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsAboutApp.
  ///
  /// In en, this message translates to:
  /// **'About Explore Egypt'**
  String get settingsAboutApp;

  /// No description provided for @logoutButton.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logoutButton;

  /// No description provided for @destinationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Destination Details'**
  String get destinationDetailsTitle;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @ratingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLabel;

  /// No description provided for @destinationHistoricalSite.
  ///
  /// In en, this message translates to:
  /// **'Historical site'**
  String get destinationHistoricalSite;

  /// No description provided for @destinationPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} photos'**
  String destinationPhotoCount(int count);

  /// No description provided for @destinationPhotoGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo gallery'**
  String get destinationPhotoGalleryTitle;

  /// No description provided for @destinationAllPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'All photos'**
  String get destinationAllPhotosTitle;

  /// No description provided for @destinationReviewsCount.
  ///
  /// In en, this message translates to:
  /// **'({count})'**
  String destinationReviewsCount(int count);

  /// No description provided for @destinationAbout.
  ///
  /// In en, this message translates to:
  /// **'About this destination'**
  String get destinationAbout;

  /// No description provided for @destinationKarnakDescription.
  ///
  /// In en, this message translates to:
  /// **'Built over two thousand years by successive pharaohs, Karnak is the largest ancient religious complex in the world, renowned for the Great Hypostyle Hall and the Avenue of Sphinxes.'**
  String get destinationKarnakDescription;

  /// No description provided for @destinationGenericDescription.
  ///
  /// In en, this message translates to:
  /// **'Discover the local highlights, culture, and experiences that make this destination unique.'**
  String get destinationGenericDescription;

  /// No description provided for @destinationBasicInformation.
  ///
  /// In en, this message translates to:
  /// **'Essential information'**
  String get destinationBasicInformation;

  /// No description provided for @destinationInformationVaries.
  ///
  /// In en, this message translates to:
  /// **'Varies by destination'**
  String get destinationInformationVaries;

  /// No description provided for @destinationOpeningHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get destinationOpeningHours;

  /// No description provided for @destinationOpeningHoursValue.
  ///
  /// In en, this message translates to:
  /// **'6:00 AM - 5:00 PM'**
  String get destinationOpeningHoursValue;

  /// No description provided for @destinationEntryFee.
  ///
  /// In en, this message translates to:
  /// **'Entry fee'**
  String get destinationEntryFee;

  /// No description provided for @destinationEntryFeeValue.
  ///
  /// In en, this message translates to:
  /// **'EGP 450'**
  String get destinationEntryFeeValue;

  /// No description provided for @destinationBestSeason.
  ///
  /// In en, this message translates to:
  /// **'Best season'**
  String get destinationBestSeason;

  /// No description provided for @destinationBestSeasonValue.
  ///
  /// In en, this message translates to:
  /// **'October - April'**
  String get destinationBestSeasonValue;

  /// No description provided for @destinationVisitDuration.
  ///
  /// In en, this message translates to:
  /// **'Visit duration'**
  String get destinationVisitDuration;

  /// No description provided for @destinationVisitDurationValue.
  ///
  /// In en, this message translates to:
  /// **'2 - 3 hours'**
  String get destinationVisitDurationValue;

  /// No description provided for @destinationShowOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get destinationShowOnMap;

  /// No description provided for @destinationPlanTrip.
  ///
  /// In en, this message translates to:
  /// **'Plan a trip'**
  String get destinationPlanTrip;

  /// No description provided for @favoriteButton.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get favoriteButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
