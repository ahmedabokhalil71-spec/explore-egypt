// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get exploreEgypt => 'EXPLORE EGYPT';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get loginSubtitle => 'Sign in with your email and password to continue.';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get login => 'Login';

  @override
  String get newToExploreEgypt => 'New to Explore Egypt? ';

  @override
  String get createAccount => 'Create Account';

  @override
  String get emailRequired => 'Please enter your email';

  @override
  String get passwordRequired => 'Please enter your password';

  @override
  String get welcomeToEgypt => 'Welcome to Egypt';

  @override
  String get welcomeDescription => 'Sign in to save your favorite landmarks, curate itineraries, and unlock bespoke travel guides.';

  @override
  String get page1_title => 'Discover the\nBeauty of Egypt';

  @override
  String get page1_description => 'Uncover ancient monuments, sacred temples, and extraordinary destinations steeped in five millennia of wonder.';

  @override
  String get page2_title => 'Explore, Plan and Enjoy';

  @override
  String get page2_description => 'Plan personalized itineraries, discover curated Nile experiences, and enjoy unforgettable moments across Egypt.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get get_started => 'Get Started';

  @override
  String get splashEgypt => 'EGYPT';

  @override
  String get splashAppName => 'Explore Egypt';

  @override
  String get splashTagline => 'TIMELESS JOURNEYS';

  @override
  String get splashLoading => 'Preparing your experience';

  @override
  String get languageScreenTitle => 'Choose Your Language';

  @override
  String get languageScreenDescription => 'Select your preferred language to continue your Egyptian journey.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishSubtitle => 'English (International)';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageArabicSubtitle => 'Arabic';

  @override
  String get languageContinue => 'Continue';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle => 'Join Explore Egypt to plan and personalize your travels.';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'Amira Hassan';

  @override
  String get fullNameRequired => 'Please enter your full name';

  @override
  String get registerEmailHint => 'you@example.com';

  @override
  String get emailInvalid => 'Please enter a valid email';

  @override
  String get createPasswordHint => 'Create a password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get agreeTerms => 'I agree to the Terms and Conditions';

  @override
  String get agreeTermsRequired => 'Please agree to the Terms and Conditions first';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get forgotPasswordTitle => 'Forgot Password?';

  @override
  String get forgotPasswordSubtitle => 'Enter the email address linked to your account and we will send you instructions to reset your password.';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get backToLogin => 'Back to Login';

  @override
  String resetPasswordSuccess(String email) {
    return 'Password reset instructions sent to $email';
  }
}
