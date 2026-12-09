// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get exploreEgypt => 'استكشف مصر';

  @override
  String get welcomeBack => 'أهلاً بعودتك';

  @override
  String get loginSubtitle => 'قم بتسجيل الدخول باستخدام بريدك الإلكتروني وكلمة المرور للمتابعة.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get emailHint => 'you@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get newToExploreEgypt => 'جديد في استكشف مصر؟ ';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get emailRequired => 'من فضلك أدخل البريد الإلكتروني';

  @override
  String get passwordRequired => 'من فضلك أدخل كلمة المرور';

  @override
  String get welcomeToEgypt => 'مرحباً بك في مصر';

  @override
  String get welcomeDescription => 'سجّل الدخول لحفظ معالمك المفضلة وتنظيم رحلاتك واكتشاف أدلة سياحية مميزة.';

  @override
  String get page1_title => 'اكتشف جمال مصر';

  @override
  String get page1_description => 'اكتشف الآثار القديمة والمعابد المقدسة والوجهات الاستثنائية التي تحكي خمسة آلاف عام من العجائب.';

  @override
  String get page2_title => 'استكشف وخطط واستمتع';

  @override
  String get page2_description => 'خطط لرحلات تناسب اهتماماتك، واكتشف تجارب النيل المميزة، واستمتع بلحظات لا تُنسى في جميع أنحاء مصر.';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get get_started => 'ابدأ الآن';

  @override
  String get splashEgypt => 'مصر';

  @override
  String get splashAppName => 'استكشف مصر';

  @override
  String get splashTagline => 'رحلات خالدة';

  @override
  String get splashLoading => 'جاري تجهيز تجربتك';

  @override
  String get languageScreenTitle => 'اختر لغتك';

  @override
  String get languageScreenDescription => 'اختر لغتك المفضلة لمواصلة رحلتك في مصر.';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageEnglishSubtitle => 'الإنجليزية (الدولية)';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageArabicSubtitle => 'اللغة العربية';

  @override
  String get languageContinue => 'متابعة';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'انضم إلى استكشف مصر لتخطيط رحلاتك وتخصيصها.';

  @override
  String get fullName => 'الاسم بالكامل';

  @override
  String get fullNameHint => 'أحمد محمد';

  @override
  String get fullNameRequired => 'من فضلك أدخل اسمك بالكامل';

  @override
  String get registerEmailHint => 'you@example.com';

  @override
  String get emailInvalid => 'من فضلك أدخل بريدًا إلكترونيًا صحيحًا';

  @override
  String get createPasswordHint => 'أنشئ كلمة مرور';

  @override
  String get passwordMinLength => 'يجب ألا تقل كلمة المرور عن 6 أحرف';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get passwordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get agreeTerms => 'أوافق على الشروط والأحكام';

  @override
  String get agreeTermsRequired => 'من فضلك وافق على الشروط والأحكام أولاً';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get forgotPasswordTitle => 'نسيت كلمة المرور؟';

  @override
  String get forgotPasswordSubtitle => 'أدخل البريد الإلكتروني المرتبط بحسابك وسنرسل إليك تعليمات إعادة تعيين كلمة المرور.';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get backToLogin => 'العودة لتسجيل الدخول';

  @override
  String resetPasswordSuccess(String email) {
    return 'تم إرسال تعليمات إعادة تعيين كلمة المرور إلى $email';
  }
}
