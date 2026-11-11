import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ar'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? arText = '',
  }) =>
      [enText, arText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Signin
  {
    'o7vn5xxv': {
      'en': 'Google',
      'ar': 'Google',
    },
    'gi6p2g9c': {
      'en': 'Apple',
      'ar': 'Apple',
    },
    '2cwtgn68': {
      'en': 'Or Signin here',
      'ar': 'أو قم بتسجيل الدخول هنا',
    },
    '0rds45sl': {
      'en': 'Email',
      'ar': 'بريد إلكتروني',
    },
    'u99g37eh': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'o9bbc1a9': {
      'en': 'Phone number is required',
      'ar': 'رقم الهاتف مطلوب',
    },
    '077piru9': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '0ktbpv19': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'hrvqqgk4': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'kzo1hqkj': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'l9ylpvl1': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'alhofm30': {
      'en': 'Don’t have an account? ',
      'ar': 'ليس لديك حساب؟',
    },
    'pa3h00mm': {
      'en': 'Sign Up',
      'ar': 'اشتراك',
    },
    'n7dk7t1q': {
      'en': 'English',
      'ar': 'English',
    },
    'cb2zw1k9': {
      'en': 'العربية',
      'ar': 'العربية',
    },
    '0r53dx9d': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Welcome
  {
    'ct4tsuyz': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Languages-old
  {
    'vglqx5g6': {
      'en': 'Known languages?',
      'ar': 'اللغات المعروفة؟',
    },
    'pkiuam04': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'jj1959f2': {
      'en': 'English',
      'ar': 'إنجليزي',
    },
    'ften31vg': {
      'en': 'German',
      'ar': 'الألمانية',
    },
    'rbymbhex': {
      'en': 'Spanish',
      'ar': 'الأسبانية',
    },
    'u8l65jzi': {
      'en': 'Arabic',
      'ar': 'عربي',
    },
    'uq0j7jjk': {
      'en': 'Use comma (,) to make a tag',
      'ar': 'استخدم الفاصلة (,) لإنشاء علامة',
    },
    '2rej7l5g': {
      'en': 'CONTINUE',
      'ar': 'يكمل',
    },
    'a25cchjm': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'qxqlsii4': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '2hwafjfk': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard1-Personal
  {
    'bl960hia': {
      'en': 'Personal Details',
      'ar': 'التفاصيل الشخصية',
    },
    'z3to7ba3': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'cl6xur0t': {
      'en': 'Add a Profile Picture',
      'ar': 'أضف صورة شخصية',
    },
    'jvxpnsal': {
      'en': 'Prefix',
      'ar': 'بادئة',
    },
    'qor5nk1f': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    'fbzu2fqe': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    '81poh0yb': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'kcq13h4e': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    'z693jmix': {
      'en': 'Mrs.',
      'ar': 'Mrs.',
    },
    'd4f2i9lk': {
      'en': 'Ms.',
      'ar': 'Ms.',
    },
    'h57stvxp': {
      'en': 'Dr.',
      'ar': 'Dr.',
    },
    'fz7iqd9y': {
      'en': 'Full Name',
      'ar': 'الاسم الكامل',
    },
    '4s4ppkb2': {
      'en': 'Date of birth',
      'ar': 'تاريخ الميلاد',
    },
    'rxh3q7lt': {
      'en': 'Gender',
      'ar': 'جنس',
    },
    '1voo75ek': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'csfm8oa6': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'w8nutc2o': {
      'en': 'Male',
      'ar': 'Male',
    },
    'kov3w8jf': {
      'en': 'Female',
      'ar': 'Female',
    },
    'jvxzeeh8': {
      'en': 'Marital Status',
      'ar': 'الحالة الاجتماعية',
    },
    '16kgwxvz': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'h0p83nsk': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    '25xyjccq': {
      'en': 'Single',
      'ar': 'Single',
    },
    'w565f8tg': {
      'en': 'Married',
      'ar': 'Married',
    },
    'fpajovw8': {
      'en': 'Country',
      'ar': 'دولة',
    },
    'aaw8wthp': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    '3xqb4g9h': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'py1a6oe5': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'fu5brwh6': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    'jd9ehioo': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'oqihu0vw': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'osxmno59': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'fboyh5h9': {
      'en': 'City',
      'ar': 'مدينة',
    },
    'fwyeegyl': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    '3dshk7y7': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'ypbzeomk': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'ddak4pfd': {
      'en': 'Next',
      'ar': 'التالي',
    },
    'xdn6ndh6': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'p2djobqr': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'g9okirpa': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'rjcd92l8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'zcwxcexz': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Forgot1-Password
  {
    '3frrlv4o': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'r507zu4l': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'tbw6tqoa': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard3-Education
  {
    'c29nnm2k': {
      'en': 'What’s Your Education?',
      'ar': 'ما هو تعليمك؟',
    },
    '569p9qcy': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'dmq9ptpc': {
      'en': 'University',
      'ar': 'جامعة',
    },
    'bp70f494': {
      'en': 'Course',
      'ar': 'دورة',
    },
    'g92mi4y2': {
      'en': 'Start Year',
      'ar': 'سنة البداية',
    },
    'e5e1ayys': {
      'en': 'Passed Out Year',
      'ar': 'سنة التخرج',
    },
    'r4qke05d': {
      'en': 'Percentage/CGPA',
      'ar': 'النسبة المئوية/المعدل التراكمي',
    },
    'nzkeq568': {
      'en': 'University',
      'ar': 'جامعة',
    },
    '7kvfu0xg': {
      'en': 'Course',
      'ar': 'دورة',
    },
    'ch46gdrb': {
      'en': 'Start Year',
      'ar': 'سنة البداية',
    },
    'a9etd8c5': {
      'en': 'Passed Out Year',
      'ar': 'سنة التخرج',
    },
    '6rqw408a': {
      'en': 'Percentage/CGPA',
      'ar': 'النسبة المئوية/المعدل التراكمي',
    },
    'g29s5yfg': {
      'en': 'Add',
      'ar': 'يضيف',
    },
    'f4xxe1hz': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    '3wvo4fim': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'ljj7qp9h': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'gd27g9vs': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'vaw0c1zp': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'vi65sfp5': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '9sz14qf1': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'lhw7kdz1': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'lqt2qxru': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'kyum8bvu': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Forgot2-CheckMail
  {
    '1xsjstyg': {
      'en': 'Check Your Email',
      'ar': 'تحقق من بريدك الإلكتروني',
    },
    'r7svp2s6': {
      'en': 'OPEN YOUR EMAIL',
      'ar': 'افتح بريدك الإلكتروني',
    },
    'el2m096i': {
      'en': 'BACK TO LOGIN',
      'ar': 'العودة إلى تسجيل الدخول',
    },
    'om6fzxjz': {
      'en': 'You have not received the email? ',
      'ar': 'لم تستلم البريد الإلكتروني؟',
    },
    'vzxhmen9': {
      'en': ' Resend',
      'ar': 'إعادة الإرسال',
    },
    '0v8pzeic': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard5-WorkExperience
  {
    'ngun4kag': {
      'en': 'Any Work Experience?',
      'ar': 'أي خبرة عمل؟',
    },
    'rbnr7l5v': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'e5w5ffqh': {
      'en': 'Designation',
      'ar': 'تعيين',
    },
    '5vgzfiws': {
      'en': 'Company',
      'ar': 'شركة',
    },
    'erqu5pcp': {
      'en': 'Joined on',
      'ar': 'انضم في',
    },
    '1jpmjer2': {
      'en': 'Left on',
      'ar': 'تم تركه على',
    },
    'wpibyrgx': {
      'en': 'Notice Period Days',
      'ar': 'أيام فترة الإشعار',
    },
    '9v7ajao1': {
      'en': 'Designation',
      'ar': 'تعيين',
    },
    'm0563cl0': {
      'en': 'Company',
      'ar': 'شركة',
    },
    'r0f21vqi': {
      'en': 'Joined on',
      'ar': 'انضم في',
    },
    'jsp34rc2': {
      'en': 'Left on',
      'ar': 'تم تركه على',
    },
    'jkbvxihf': {
      'en': 'Currently Working here',
      'ar': 'أعمل حاليا هنا',
    },
    'svx82nv2': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'byzzwioz': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'az5mqc1n': {
      'en': 'No',
      'ar': 'No',
    },
    'fthgq071': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    '1p93yswk': {
      'en': 'Add',
      'ar': 'يضيف',
    },
    '5ircvmtt': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    'hsrifi8b': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'cxmto22y': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ef0aky3k': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'rujrz2bo': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '29lpg5q4': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Location-old
  {
    '00w8h3tt': {
      'en': 'Location Preferences? ',
      'ar': 'تفضيلات الموقع؟',
    },
    'iagv2tzr': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'nmmasc5t': {
      'en': 'Al Jahra',
      'ar': 'الجهراء',
    },
    '0km4cwie': {
      'en': 'Kuwait City',
      'ar': 'مدينة الكويت',
    },
    's7zwv3i5': {
      'en': 'Kuwait',
      'ar': 'الكويت',
    },
    'qrfuupjm': {
      'en': 'Al ',
      'ar': 'ال',
    },
    'pffig5h4': {
      'en': 'Use comma (,) to make a tag',
      'ar': 'استخدم الفاصلة (,) لإنشاء علامة',
    },
    'e5gnf1pg': {
      'en': 'CONTINUE',
      'ar': 'يكمل',
    },
    '7m34h6js': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'niizveb1': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ajde18tq': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard8-Bio
  {
    '6jgp8chc': {
      'en': 'Tell us a little about yourself...',
      'ar': 'أخبرنا القليل عن نفسك...',
    },
    'toskt401': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'g3mz5wnh': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '8xfy8334': {
      'en':
          'Tip: Write a short introduction about yourself. You can mention your career goals, interests, or any achievements you\'re proud of. Keep it brief and relevant to the job you’re looking for!”',
      'ar':
          'نصيحة: اكتب مقدمة قصيرة عن نفسك. يمكنك ذكر أهدافك المهنية أو اهتماماتك أو أي إنجازات تفتخر بها. اجعل المقدمة مختصرة ومرتبطة بالوظيفة التي تبحث عنها!',
    },
    '5liabxf4': {
      'en': 'Finish',
      'ar': 'ينهي',
    },
    '6drv4yqw': {
      'en': 'Tell us about yourself...',
      'ar': 'أخبرنا عن نفسك...',
    },
    '59ju4iej': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Signup
  {
    '4zif3zmm': {
      'en': 'Google',
      'ar': 'Google',
    },
    'r7b26s3g': {
      'en': 'Apple',
      'ar': 'Apple',
    },
    'zhm0tqac': {
      'en': 'Or Signin here',
      'ar': 'أو قم بتسجيل الدخول هنا',
    },
    'rrnn9ds1': {
      'en': 'Email',
      'ar': 'بريد إلكتروني',
    },
    'dub0opx2': {
      'en': 'Please select...',
      'ar': '',
    },
    'kyh98xl6': {
      'en': 'Search...',
      'ar': '',
    },
    'tegzpxto': {
      'en': 'Mobile Number',
      'ar': '',
    },
    '445vrw4d': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    't9bwmbsb': {
      'en': 'Confirm Password',
      'ar': 'تأكيد كلمة المرور',
    },
    '08s47ded': {
      'en': 'Field is required',
      'ar': 'البريد الإلكتروني مطلوب',
    },
    '13nlj53x': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'sp76hugi': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'bczmk0mw': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'p2kw4lo7': {
      'en': 'Field is required',
      'ar': 'كلمة المرور مطلوبة',
    },
    'vv0yut8n': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'cy1ebgux': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '6i24c7w8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ug63rhcp': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Forgot3-Successfull
  {
    '8ccvubhr': {
      'en': 'Successfully',
      'ar': 'بنجاح',
    },
    'gljm16b9': {
      'en':
          'Your password has been updated, please change \nyour password regularly to avoid this happening',
      'ar':
          'لقد تم تحديث كلمة المرور الخاصة بك، يرجى تغيير كلمة المرور الخاصة بك بانتظام لتجنب حدوث ذلك',
    },
    'mz0vv3q6': {
      'en': 'CONTINUE',
      'ar': 'يكمل',
    },
    'uyrw8ev3': {
      'en': 'BACK TO LOGIN',
      'ar': 'العودة إلى تسجيل الدخول',
    },
    'eukijuo7': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Add-Resume
  {
    '7fnmso2i': {
      'en': 'Upload your resume',
      'ar': 'قم بتحميل سيرتك الذاتية',
    },
    'db0lxd7c': {
      'en': 'Upload CV/Resume',
      'ar': 'تحميل السيرة الذاتية',
    },
    'o8sbc88x': {
      'en':
          'Upload files in PDF format up to 5 MB. Just upload it once and you can use it in your next application.',
      'ar':
          'قم بتحميل الملفات بتنسيق PDF بحجم يصل إلى 5 ميجا بايت. ما عليك سوى تحميلها مرة واحدة ويمكنك استخدامها في تطبيقك التالي.',
    },
    '1mnm9imr': {
      'en': ' at ',
      'ar': 'في',
    },
    'fyvu656g': {
      'en': 'Save',
      'ar': 'يحفظ',
    },
    'ul8lpx8g': {
      'en': 'Add Resume',
      'ar': 'أضف السيرة الذاتية',
    },
    'qw2l3zxi': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Contactus
  {
    '4enzuma1': {
      'en': '+965 69973312',
      'ar': '+965 69973312',
    },
    'gczhjedp': {
      'en': 'info@talenttribe.org',
      'ar': 'info@talenttribe.org',
    },
    'n3kvat7f': {
      'en': 'talent-tribe-kwt',
      'ar': 'talent-tribe-kwt',
    },
    '3rurycny': {
      'en': '@talenttribekwt',
      'ar': 'talenttribekwt@',
    },
    '2zyaz0ua': {
      'en': 'Contact Us',
      'ar': 'اتصل بنا',
    },
  },
  // Profile
  {
    'glbelmf4': {
      'en': ' ',
      'ar': '',
    },
    'fvi7oq1g': {
      'en': 'Profile\ncompletion',
      'ar': 'إكمال الملف الشخصي',
    },
    '791zphu4': {
      'en': '8/10',
      'ar': '8/10',
    },
    '1g8h9kbg': {
      'en': ' Completed',
      'ar': 'مكتمل',
    },
    '3btbepoi': {
      'en': 'Hello World',
      'ar': 'مرحبا بالعالم',
    },
    'tr67iy62': {
      'en': 'Jobs\nSelected',
      'ar': 'الوظائف\nالمختارة',
    },
    'l440bihk': {
      'en': '6 Jobs',
      'ar': '6 وظائف',
    },
    '6307yx3p': {
      'en': ' So far',
      'ar': 'حتى الآن',
    },
    'cofb5clx': {
      'en': 'Hello World',
      'ar': 'مرحبا بالعالم',
    },
    '2ngs5wsi': {
      'en': 'N/A',
      'ar': 'غير متاح',
    },
    't8uxdgnp': {
      'en': 'N/A',
      'ar': 'غير متاح',
    },
    'qzt5rsxh': {
      'en': 'N/A',
      'ar': 'غير متاح',
    },
    '77q4yf7r': {
      'en': 'Read',
      'ar': 'يقرأ',
    },
    '1uck27s5': {
      'en': 'Write',
      'ar': 'يكتب',
    },
    'gnowv6wr': {
      'en': 'Speak',
      'ar': 'يتكلم',
    },
    '5qqft5hp': {
      'en': 'N/A',
      'ar': 'غير متاح',
    },
    'lzsmia9p': {
      'en': ' at ',
      'ar': 'في',
    },
    'd2pzzwri': {
      'en': 'Built with ',
      'ar': 'Built with ',
    },
    'xbrn8yne': {
      'en': '❤️ ',
      'ar': '❤️ ',
    },
    'b2fhuitp': {
      'en': 'by ',
      'ar': 'by ',
    },
    'jel0ccog': {
      'en': 'websiteK',
      'ar': 'websiteK',
    },
    'pkngrdyd': {
      'en': 'Resume',
      'ar': 'سيرة ذاتية',
    },
    'k1mikp38': {
      'en': ' at ',
      'ar': 'في',
    },
    'eo1wnwwt': {
      'en': ' at ',
      'ar': 'في',
    },
    'bqgqexta': {
      'en': 'Profile',
      'ar': 'حساب تعريفي',
    },
  },
  // MembershipPurchase
  {
    'l3nepfau': {
      'en': 'KD',
      'ar': 'ك د',
    },
    '925fhly8': {
      'en': ' Days',
      'ar': 'أيام',
    },
    'i0cvwrlu': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Profile-Edit
  {
    'cm41ccer': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'tzs4ye6i': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    'umt7uvev': {
      'en': 'Mrs.',
      'ar': 'Mrs.',
    },
    'ubujxlft': {
      'en': 'Ms.',
      'ar': 'Ms.',
    },
    '4iqg20yf': {
      'en': 'Dr.',
      'ar': 'Dr.',
    },
    'av7mmfiy': {
      'en': 'Other',
      'ar': 'آخر',
    },
    '8s7tq5yz': {
      'en': '619 3456 7890',
      'ar': '619 3456 7890',
    },
    '8oavgwtr': {
      'en': '+965',
      'ar': '+965',
    },
    'txv5rmmn': {
      'en': 'Please select nationality.',
      'ar': 'الرجاء الاختيار..',
    },
    'kvf6l6nh': {
      'en': 'Please select nationality.',
      'ar': 'ابحث عن بلد...',
    },
    'hjue3cd1': {
      'en': 'Indian',
      'ar': 'Indian',
    },
    'abz5n54e': {
      'en': 'European',
      'ar': 'European',
    },
    'u5tzv99u': {
      'en': 'Russian',
      'ar': 'Russian',
    },
    '8d59pwuv': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'phvut2v4': {
      'en': 'Search for a Country...',
      'ar': 'ابحث عن بلد...',
    },
    'vfbr2k3h': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'b7chg0vm': {
      'en': 'Please select Region...',
      'ar': 'الرجاء تحديد المنطقة...',
    },
    'izqr49mr': {
      'en': 'Search for a Region...',
      'ar': 'البحث عن منطقة...',
    },
    'd14w7auu': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'eim7b92w': {
      'en': 'City',
      'ar': 'مدينة',
    },
    'dl7hcqe3': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    '61zer2ng': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'yiujn3hg': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'ov0but87': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'xybxhxhg': {
      'en': 'Full name is required',
      'ar': 'الاسم الكامل مطلوب',
    },
    'oq40e8w9': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'm5y8jrbv': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'wastx9e3': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'pft07esp': {
      'en': 'Email is required',
      'ar': 'البريد الإلكتروني مطلوب',
    },
    'amzgfb97': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'qq6diczw': {
      'en': 'LinkedIn is required',
      'ar': 'مطلوب LinkedIn',
    },
    'q6pn5ckj': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'o06251ho': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Notification
  {
    'qurmqva5': {
      'en': ' Notification',
      'ar': 'إشعارات',
    },
    '8ohuee2c': {
      'en': 'Clear All',
      'ar': 'مسح الكل',
    },
    'x1hto0w3': {
      'en': 'Found a job offer for you!',
      'ar': 'وجدت عرض عمل بالنسبة لك!',
    },
    'hgvx7avz': {
      'en':
          'Your resume got selected in websitek. further details will be sent soon.',
      'ar':
          'لقد تم اختيار سيرتك الذاتية في موقعنا. سيتم إرسال المزيد من التفاصيل قريبا.',
    },
    'mf1109q3': {
      'en': '45 minutes ago',
      'ar': 'منذ 45 دقيقة',
    },
    '9guqmagf': {
      'en': 'Delete',
      'ar': 'يمسح',
    },
    'm4zt42bg': {
      'en': 'Found a job offer for you!',
      'ar': 'لقد وجدت عرض عمل لك!',
    },
    'zrowompu': {
      'en':
          'Your resume got selected in websitek. further details will be sent soon.',
      'ar':
          'لقد تم اختيار سيرتك الذاتية في موقعنا. سيتم إرسال المزيد من التفاصيل قريبا.',
    },
    '1saycjpx': {
      'en': '45 minutes ago',
      'ar': 'منذ 45 دقيقة',
    },
    'a46curxd': {
      'en': 'Delete',
      'ar': 'يمسح',
    },
    'p5akef21': {
      'en': 'Notification',
      'ar': 'إشعار',
    },
  },
  // Settings
  {
    '69pit2au': {
      'en': 'Notifications',
      'ar': 'إشعارات',
    },
    'gzxuxfti': {
      'en': 'Logout',
      'ar': 'تسجيل الخروج',
    },
    'v88rb76v': {
      'en': 'Powered by ',
      'ar': 'مدعوم بواسطة',
    },
    'a5qvfq1l': {
      'en': 'Websitek',
      'ar': 'الموقع الإلكتروني',
    },
    'ks7u3xp5': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'w5cfwtwy': {
      'en': 'Settings',
      'ar': 'إعدادات',
    },
  },
  // UpdatePassword
  {
    'cs5kd3kk': {
      'en': 'Old Password',
      'ar': 'كلمة المرور القديمة',
    },
    'f0rnft4s': {
      'en': 'New Password',
      'ar': 'كلمة المرور الجديدة',
    },
    'votvmfqi': {
      'en': 'Confirm Password',
      'ar': 'تأكيد كلمة المرور',
    },
    'uliorc6p': {
      'en': 'UPDATE',
      'ar': 'تحديث',
    },
    '40vwnuhu': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'o50xazqt': {
      'en': 'minimum 8 characters',
      'ar': 'الحد الأدنى 8 أحرف',
    },
    'scy3jon2': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'k4y57ayy': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'iux9wtou': {
      'en': 'minimum 8 characters',
      'ar': 'الحد الأدنى 8 أحرف',
    },
    'kz1tbxxd': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '11hsxo73': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '4jxhf2d5': {
      'en': 'minimum 8 characters',
      'ar': 'الحد الأدنى 8 أحرف',
    },
    '5bxdmk35': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'syhee3lu': {
      'en': 'Update Password',
      'ar': 'تحديث كلمة المرور',
    },
    'n2uci2uw': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard7-Location
  {
    '3hf7k1ya': {
      'en': 'Country',
      'ar': 'دولة',
    },
    '05yosqoq': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'lban140k': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'tyhuxfmv': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'lax4otf0': {
      'en': 'india',
      'ar': 'india',
    },
    'ykb7zr70': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    '0uh0ae4f': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    'i2du0rsw': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '78dmirdv': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'tg2d0zfw': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'rj0vj8um': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'wid7s3uw': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    'smvivv43': {
      'en': 'Add',
      'ar': 'يضيف',
    },
    'k2wnv2su': {
      'en': 'Next',
      'ar': 'التالي',
    },
    'wbccd3jg': {
      'en': 'Next',
      'ar': 'التالي',
    },
    '6pd4chof': {
      'en': 'Location Preferences? ',
      'ar': 'تفضيلات الموقع؟',
    },
    '292ty4wd': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard2-Languages
  {
    '7uwg7ybj': {
      'en': 'Select Languages',
      'ar': 'اختر اللغات',
    },
    'a15z3uq5': {
      'en': 'Search',
      'ar': 'يبحث',
    },
    'a404grmy': {
      'en': 'Arabic',
      'ar': 'Arabic',
    },
    'bgkorgip': {
      'en': 'English',
      'ar': 'English',
    },
    '1l28tctl': {
      'en': 'Read',
      'ar': 'يقرأ',
    },
    '6c26lb2u': {
      'en': 'Write',
      'ar': 'يكتب',
    },
    'dy1ro6ez': {
      'en': 'Speak',
      'ar': 'يتكلم',
    },
    '9yxgs0ym': {
      'en': 'Next',
      'ar': 'التالي',
    },
    '79mt59tk': {
      'en': 'Next',
      'ar': 'التالي',
    },
    'igu2aaxu': {
      'en': 'How many languages\ndo you know?',
      'ar': 'كم لغة تعرف؟',
    },
    '4f0j0dwq': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Checkout
  {
    'gryey4d0': {
      'en': ' KD',
      'ar': 'ك د',
    },
    'jvhmgvbx': {
      'en': ' Days',
      'ar': 'أيام',
    },
    'b6wlu1ew': {
      'en': 'I have read & agreed to the ',
      'ar': 'لقد قرأت ووافقت على',
    },
    'xigf307g': {
      'en': 'Terms & Conditions',
      'ar': 'الشروط والأحكام',
    },
    '6odtp6ej': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Success
  {
    'ubx3ndmg': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    'h9vc8rgs': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // MyOrders
  {
    'xx19whci': {
      'en': 'Payment Mode',
      'ar': 'طريقة الدفع',
    },
    'hmtf6742': {
      'en': 'Transaction ID',
      'ar': 'معرف المعاملة',
    },
    '9eulh1vy': {
      'en': 'Payment Type',
      'ar': 'نوع الدفع',
    },
    'jnq1eru1': {
      'en': 'No Subscriptions',
      'ar': 'لا يوجد اشتراكات',
    },
    'kti09olt': {
      'en': 'Purchase our Membership & come back to check on subscriptions!!',
      'ar': 'قم بشراء عضويتنا ثم عد مرة أخرى للتحقق من الاشتراكات!!',
    },
    '51jkw6ns': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // MyMembership
  {
    '8grv0i57': {
      'en': 'Expired Membership Plans',
      'ar': 'خطط العضوية منتهية الصلاحية',
    },
    'f8el75m3': {
      'en': 'Expired on ',
      'ar': 'انتهت صلاحيتها في',
    },
    'cv8aq6nf': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard4-WorkExperienceInitial
  {
    'b0ciq9t3': {
      'en': 'Any Work Experience?',
      'ar': 'أي خبرة عمل؟',
    },
    '2qnk57od': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'xlv94apy': {
      'en': 'Fresher',
      'ar': 'Fresher',
    },
    'off9mmdd': {
      'en': 'Experienced',
      'ar': 'Experienced',
    },
    'txu4kkzr': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    'pkranlku': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'yvhzrv92': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '8ba7qqq6': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'dmo5sw9b': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'wcvyuwp0': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'gurj3rbw': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '418ncev7': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'cqmwasbe': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'dw5umpzo': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Failed
  {
    'g00o1zlv': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    'pmyfpyb6': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard6-Skills
  {
    'wzbhlpzg': {
      'en': 'Skills?',
      'ar': 'مهارات؟',
    },
    '8t1e6av1': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    '93wfmyt1': {
      'en': 'Enter your skills here',
      'ar': 'أدخل مهاراتك هنا',
    },
    'u98d4hvk': {
      'en': 'Add',
      'ar': 'يضيف',
    },
    '7dj8pblp': {
      'en': 'Continue',
      'ar': 'يكمل',
    },
    'fnezpudy': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'wnm88d68': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'qpw4l4ia': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // VerifyPayment
  {
    'oykl2sjv': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Home
  {
    'fpb0y5nx': {
      'en': 'Get your job',
      'ar': 'احصل على وظيفتك',
    },
    '8rtmqdkk': {
      'en': '10X FASTER THAN THE OTHERS',
      'ar': '10x أسرع من الآخرين',
    },
    '7hg2j0v2': {
      'en': 'Upload Now',
      'ar': 'تحميل الآن',
    },
    'pcqrh8x9': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // test
  {
    'aohalbnf': {
      'en': 'Upload',
      'ar': 'رفع',
    },
    'cy6d0y9u': {
      'en': 'Name: ',
      'ar': 'اسم:',
    },
    '7p05wk1l': {
      'en': 'Email: ',
      'ar': 'بريد إلكتروني:',
    },
    'jjwgv4no': {
      'en': 'Phone: ',
      'ar': 'هاتف:',
    },
    'xbtx754h': {
      'en': 'Summary: ',
      'ar': 'ملخص:',
    },
    'b9cnyzol': {
      'en': 'Experience: ',
      'ar': 'خبرة:',
    },
    'dia913g9': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main1_Upload
  {
    '5nq1s3h7': {
      'en': 'Resume',
      'ar': 'سيرة ذاتية',
    },
    'm0vw7ycr': {
      'en': '60 KB of 12O KB • ',
      'ar': '60 كيلوبايت من 120 كيلوبايت •',
    },
    '5yzh844e': {
      'en': ' at ',
      'ar': 'في',
    },
    'c8z1e9wv': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main2_Processes
  {
    'mbxaur2e': {
      'en': 'Step ',
      'ar': '',
    },
    'bpqpckdm': {
      'en': '1',
      'ar': '',
    },
    'hbawc1vp': {
      'en': '/',
      'ar': '',
    },
    'fjiibw4i': {
      'en': '5',
      'ar': '',
    },
    'nc4tjtj8': {
      'en': 'Parsing Your Resume...',
      'ar': 'تحليل سيرتك الذاتية...',
    },
    'boir1br5': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Parsed-Details
  {
    'pytdwjww': {
      'en': 'Personal Details',
      'ar': 'التفاصيل الشخصية',
    },
    'dtcpfd4a': {
      'en': 'Prefix',
      'ar': 'بادئة',
    },
    'znaqvy6d': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    '4vuuartd': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'pqq4aoi9': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    'iw8ka8y7': {
      'en': 'Mrs.',
      'ar': 'Mrs.',
    },
    's6u9ji2x': {
      'en': 'Ms.',
      'ar': 'Ms.',
    },
    'hm58nwc1': {
      'en': 'Dr.',
      'ar': 'Dr.',
    },
    'g6igf0c6': {
      'en': 'Full name',
      'ar': 'الاسم الكامل',
    },
    '0santgrb': {
      'en': 'Date of birth',
      'ar': 'تاريخ الميلاد',
    },
    'e9hgrpmv': {
      'en': 'Gender',
      'ar': 'جنس',
    },
    'ety5khck': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    '060tim7j': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'vxekffp3': {
      'en': 'Male',
      'ar': 'ذكر',
    },
    'lo7q5amw': {
      'en': 'Female',
      'ar': 'أنثى',
    },
    'p6hkvjni': {
      'en': 'Marital Status',
      'ar': 'الحالة الاجتماعية',
    },
    'r7beks9c': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'jvwrixyt': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'hqt5u4zp': {
      'en': 'Single',
      'ar': 'Single',
    },
    '7s0miwui': {
      'en': 'Married',
      'ar': 'Married',
    },
    '7109obs3': {
      'en': 'Country',
      'ar': 'دولة',
    },
    'fwqdp1hd': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'gyao6nzh': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    '2wx90wu3': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'r4ft5xrt': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    '623sgxrz': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'oh4y0khf': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'gsya38y3': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '99or7wqu': {
      'en': 'City',
      'ar': 'مدينة',
    },
    'x9p255dm': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'x3clxe32': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'ikdaye0b': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'dtkpsdcy': {
      'en': 'Location Preference',
      'ar': 'تفضيلات الموقع',
    },
    '35qe20rc': {
      'en': 'CONTINUE',
      'ar': 'يكمل',
    },
    '6xj817i1': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '9nyrlsk1': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'x6ffkhzh': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '6x8aaf29': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'sw4ifomf': {
      'en': 'Resume Details',
      'ar': 'تفاصيل السيرة الذاتية',
    },
    'q0mt2ob5': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main3_Personal
  {
    'por32wfm': {
      'en': ' *',
      'ar': '*',
    },
    'e974e6r5': {
      'en': 'Prefix ',
      'ar': 'بادئة',
    },
    '8hzm1sr2': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'uqvrsoo6': {
      'en': 'Mr.',
      'ar': 'Mr.',
    },
    '8x16uhig': {
      'en': 'Mrs.',
      'ar': 'Mrs.',
    },
    'bkesrj52': {
      'en': 'Ms.',
      'ar': 'Ms.',
    },
    'hv0y9o1t': {
      'en': 'Dr.',
      'ar': 'Dr.',
    },
    'si48xi5e': {
      'en': ' *',
      'ar': '*',
    },
    'dhi8uq1f': {
      'en': 'Full Name ',
      'ar': 'الاسم الكامل',
    },
    '6rwgddpu': {
      'en': ' *',
      'ar': '*',
    },
    'egcmujk3': {
      'en': 'Email',
      'ar': 'بريد إلكتروني',
    },
    '56cpccs7': {
      'en': ' *',
      'ar': '*',
    },
    'q6ux5sx9': {
      'en': 'Phone Number',
      'ar': 'رقم التليفون',
    },
    'qzbqfcnc': {
      'en': 'Linked In',
      'ar': 'لينكد إن',
    },
    'wy4qso8d': {
      'en': ' *',
      'ar': '*',
    },
    '31xxgw1e': {
      'en': 'Date of birth ',
      'ar': 'تاريخ الميلاد',
    },
    'i3r7dgpv': {
      'en': 'Marital Status ',
      'ar': 'الحالة الاجتماعية',
    },
    'gtj308l7': {
      'en': ' *',
      'ar': '*',
    },
    'qg2w7dm4': {
      'en': 'Gender ',
      'ar': 'جنس',
    },
    'i0iasfym': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'vk54kz01': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'fgimshu4': {
      'en': 'Male',
      'ar': 'Male',
    },
    '20lame97': {
      'en': 'Female',
      'ar': 'Female',
    },
    'ovao242k': {
      'en': 'Other',
      'ar': 'Other',
    },
    '7yr3le04': {
      'en': ' *',
      'ar': '*',
    },
    'gq0x0cqo': {
      'en': 'Marital Status ',
      'ar': 'الحالة الاجتماعية',
    },
    'h9neiyi9': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    '1sasfvm6': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    '1pxizz1r': {
      'en': 'Single',
      'ar': 'Single',
    },
    'vmub6p0i': {
      'en': 'Married',
      'ar': 'Married',
    },
    'a6mfckvj': {
      'en': ' *',
      'ar': '*',
    },
    'x49ucgsf': {
      'en': 'Bio',
      'ar': 'السيرة الذاتية',
    },
    'zkr9510f': {
      'en': 'Describe yourself',
      'ar': 'وصف نفسك',
    },
    'm4yh7oqc': {
      'en': ' *',
      'ar': '*',
    },
    'qmd2r7ta': {
      'en': 'Nationality',
      'ar': 'جنسية',
    },
    '4u7mc1hq': {
      'en': 'Please select nationality.',
      'ar': 'الرجاء الاختيار..',
    },
    'ee4ofk33': {
      'en': 'Please select nationality.',
      'ar': 'ابحث عن بلد...',
    },
    'ocw9ty9j': {
      'en': 'Indian',
      'ar': 'Indian',
    },
    '3jwpm3k0': {
      'en': 'European',
      'ar': 'European',
    },
    'j8hlzgut': {
      'en': 'Russian',
      'ar': 'Russian',
    },
    '8jpf5ei6': {
      'en': 'Country',
      'ar': 'دولة',
    },
    'meqv0wba': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    'd8aeyzww': {
      'en': 'Search for a Country...',
      'ar': 'ابحث عن بلد...',
    },
    '7xp6qfkb': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '8srvavgg': {
      'en': ' *',
      'ar': '*',
    },
    '03k074ai': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    'gwioa9fm': {
      'en': 'Please select...',
      'ar': 'الرجاء الاختيار...',
    },
    '4gijrt97': {
      'en': 'Search for a Region...',
      'ar': 'البحث عن منطقة...',
    },
    'qrao8s5m': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '92mfcnhe': {
      'en': ' *',
      'ar': '*',
    },
    'lpxwn3aj': {
      'en': 'City',
      'ar': 'مدينة',
    },
    'rwfvqkqk': {
      'en': 'Search for a City...',
      'ar': 'ابحث عن مدينة...',
    },
    'lh4q2vkk': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'sntvmbbk': {
      'en': 'Preferred Location',
      'ar': 'الموقع المفضل',
    },
    'nzdkceon': {
      'en': 'Country',
      'ar': 'دولة',
    },
    '398dgdww': {
      'en': 'Country',
      'ar': 'دولة',
    },
    '0y0nl3qm': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '1xmll1d0': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'c8bq2pyh': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'yk4lvs0e': {
      'en': 'india',
      'ar': 'india',
    },
    'kmydxsou': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    '6536oef0': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    'a9fohlaj': {
      'en': ' *',
      'ar': '*',
    },
    'xlnfiy7a': {
      'en': 'Region',
      'ar': 'منطقة',
    },
    'yuqxtf6g': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'i4wdv3q9': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    '4lvm4yin': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    '6r32jabe': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'zgrj3dnf': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    'tsr5no8d': {
      'en': 'Add',
      'ar': 'يضيف',
    },
    '5vbb5cjd': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '7shyyfwe': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'v53gny10': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '862s5c8f': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '4trv5z16': {
      'en': 'Phone number is required',
      'ar': 'رقم الهاتف مطلوب',
    },
    'jvleych8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '0b8t4to6': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'xkwdzk00': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'w0s20hw3': {
      'en': 'Describe yourself is required',
      'ar': 'وصف نفسك مطلوب',
    },
    '1mg6x51t': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ntms106j': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main4_Education
  {
    '29vkie7z': {
      'en': ' *',
      'ar': '*',
    },
    'd7kj4y11': {
      'en': 'Higher Education',
      'ar': 'التعليم العالي',
    },
    'qam78zbg': {
      'en': 'Select here..',
      'ar': 'إختر هنا..',
    },
    'wy1zodmd': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'n92qacfh': {
      'en': 'Secondary Education',
      'ar': '12th',
    },
    'k78vnd09': {
      'en': 'Diploma Level',
      'ar': 'UG',
    },
    'lxqkzp3o': {
      'en': 'Master Degree',
      'ar': 'PG',
    },
    'rvim1swh': {
      'en': 'Doctorate',
      'ar': 'PhD',
    },
    '2cfwjt3l': {
      'en': ' *',
      'ar': '*',
    },
    '5jore275': {
      'en': 'University',
      'ar': 'جامعة',
    },
    '5x1nmzl2': {
      'en': ' *',
      'ar': '*',
    },
    'gy7ef8yl': {
      'en': 'Course',
      'ar': 'دورة',
    },
    'k1cwzpz2': {
      'en': 'Select here..',
      'ar': 'إختر هنا..',
    },
    'dt5fza5n': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    's68enoi5': {
      'en': 'Secondary Education',
      'ar': '10th',
    },
    'whwjv8s6': {
      'en': 'Diploma Level',
      'ar': '12th',
    },
    'rtsfh3wx': {
      'en': 'Master Degree',
      'ar': 'UG',
    },
    '391ep6e9': {
      'en': 'Doctorate',
      'ar': 'PG',
    },
    'pyoqw021': {
      'en': ' *',
      'ar': '*',
    },
    'fqtv7ch0': {
      'en': 'Percentage/CGPA',
      'ar': 'النسبة المئوية/المعدل التراكمي',
    },
    'tocf7ecn': {
      'en': 'University is required',
      'ar': 'الجامعة مطلوبة',
    },
    '3zkjcmbu': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '6ee8v7sr': {
      'en': 'Course is required',
      'ar': 'الدورة مطلوبة',
    },
    '12b75b25': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    's5quvu9s': {
      'en': 'Percentage is required',
      'ar': 'النسبة المئوية مطلوبة',
    },
    'lpcbwx6m': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'trscujie': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main6_Work
  {
    '2d1wvv6x': {
      'en': 'Notice Period Days',
      'ar': 'أيام فترة الإشعار',
    },
    '4pqalme4': {
      'en': ' *',
      'ar': '*',
    },
    'w9j9kl19': {
      'en': 'Career Domains',
      'ar': 'مجالات المهنة',
    },
    'c4ucfuqy': {
      'en': 'Select Career Domains...',
      'ar': 'حدد مجالات المهنة...',
    },
    '560gcpjq': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'jvoc24gf': {
      'en': ' *',
      'ar': '*',
    },
    'kuyi780c': {
      'en': 'Total Experience in years',
      'ar': 'إجمالي الخبرة بالسنوات',
    },
    'bjd57pc1': {
      'en': 'TextField',
      'ar': 'حقل النص',
    },
    '7i9b6lq9': {
      'en': ' *',
      'ar': '*',
    },
    'adf5h5gf': {
      'en': 'Current CTC in Thousands/year',
      'ar': 'CTC الحالي بالآلاف/السنة',
    },
    'c1lfyhd3': {
      'en': 'KWD',
      'ar': '',
    },
    'mqjm8j93': {
      'en': 'Search...',
      'ar': '',
    },
    'cyd5kcnr': {
      'en': 'KWD',
      'ar': 'KWD',
    },
    'po4k6zem': {
      'en': ' *',
      'ar': '*',
    },
    '6syaqu8z': {
      'en': 'Type of Employment',
      'ar': 'نوع العمل',
    },
    '8rgqgmlj': {
      'en': 'Full Time',
      'ar': 'Full Time',
    },
    '55w7zmb4': {
      'en': 'Part Time',
      'ar': 'Part Time',
    },
    'u3zvv2f6': {
      'en': ' *',
      'ar': '*',
    },
    'ocy4ei5a': {
      'en': 'Notice Period       ',
      'ar': 'فترة إشعار',
    },
    'pyzo4myk': {
      'en': 'Select...',
      'ar': 'يختار...',
    },
    'lq30zqt9': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'i9nuqr3f': {
      'en': 'Immediate',
      'ar': 'مباشر',
    },
    'ohewocl4': {
      'en': '15 Days',
      'ar': '15 يوما',
    },
    'kts213t8': {
      'en': '30 Days',
      'ar': '30 يوما',
    },
    'iag1lj92': {
      'en': '60 Days',
      'ar': '60 يوما',
    },
    'r82f7gkn': {
      'en': '90 Days',
      'ar': '90 يوما',
    },
    'jqpt4eyt': {
      'en': 'Experience in years is required',
      'ar': 'يشترط الخبرة بالسنوات',
    },
    'rebdkx3u': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'up90j9rd': {
      'en': 'CTC in thousands/year is required',
      'ar': 'مطلوب CTC بالآلاف / سنة',
    },
    '0udpwcyt': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'lqogid0h': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Languages
  {
    'zh9powx2': {
      'en': '',
      'ar': 'Arabic',
    },
    'dhvn3hsu': {
      'en': 'Select Languages',
      'ar': 'اختر اللغات',
    },
    'twr4h4mo': {
      'en': 'Search',
      'ar': 'يبحث',
    },
    'jnjloamy': {
      'en': 'Arabic',
      'ar': 'Arabic',
    },
    'fdvryjo3': {
      'en': 'English',
      'ar': 'English',
    },
    'aun3u06d': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Education
  {
    'q1ggiydz': {
      'en': 'Select here..',
      'ar': 'إختر هنا..',
    },
    'zf4rqbng': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'pmtpd2d1': {
      'en': 'Secondary Education',
      'ar': '10th',
    },
    'z4rwhm9e': {
      'en': 'Diploma Level',
      'ar': '12th',
    },
    '3pn9a1za': {
      'en': 'Master Degree',
      'ar': 'UG',
    },
    'tjfr7e33': {
      'en': 'Doctorate',
      'ar': 'PG',
    },
    '8tbekedw': {
      'en': 'Select here..',
      'ar': 'إختر هنا..',
    },
    'r6v5oe50': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    '3rb7eeky': {
      'en': 'Secondary Education',
      'ar': '10th',
    },
    '7rpg2wzl': {
      'en': 'Diploma Level',
      'ar': '12th',
    },
    'n0h4639p': {
      'en': 'Master\'s Degree',
      'ar': 'UG',
    },
    '8cinblku': {
      'en': 'Doctorate',
      'ar': 'PG',
    },
    'q28y0y3w': {
      'en': 'University is required',
      'ar': 'الجامعة مطلوبة',
    },
    '41e65qso': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'lrln5cam': {
      'en': 'course is required',
      'ar': 'الدورة مطلوبة',
    },
    'og9f7m7t': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'lhhd73wv': {
      'en': 'Percentage is required',
      'ar': 'النسبة المئوية مطلوبة',
    },
    't4az3r5m': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '2uwyyd1a': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Work
  {
    '8gu0rt10': {
      'en': ' *',
      'ar': '*',
    },
    'ej6vglh4': {
      'en': 'Career Domains',
      'ar': 'مجالات المهنة',
    },
    'b207uecj': {
      'en': 'Select Career Domains...',
      'ar': 'حدد مجالات المهنة...',
    },
    'g0a7uu29': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'sy9c8mcv': {
      'en': ' *',
      'ar': '*',
    },
    '8kcjx02y': {
      'en': 'Total Experience in years',
      'ar': 'إجمالي الخبرة بالسنوات',
    },
    'fyg2ohc4': {
      'en': ' *',
      'ar': '*',
    },
    'ceje1xgi': {
      'en': 'Current CTC in Thousands/year',
      'ar': 'CTC الحالي بالآلاف/السنة',
    },
    '1atfzmdc': {
      'en': 'CTC in thousands/year',
      'ar': 'CTC بالآلاف/السنة',
    },
    'o4i29q8k': {
      'en': 'KWD',
      'ar': '',
    },
    'rezma36o': {
      'en': 'Search...',
      'ar': '',
    },
    'n8r2wwhf': {
      'en': 'Full Time',
      'ar': 'Full Time',
    },
    'euq56e7d': {
      'en': 'Part Time',
      'ar': 'Part Time',
    },
    '2job7kzt': {
      'en': 'Select...',
      'ar': 'يختار...',
    },
    'vqbwft10': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'djggaqma': {
      'en': 'Immediate',
      'ar': 'Immediate',
    },
    'sluf83nd': {
      'en': '15 Days',
      'ar': '15 Days',
    },
    '2nmshi2c': {
      'en': '30 Days',
      'ar': '30 Days',
    },
    'w8hwmqkx': {
      'en': '60 Days',
      'ar': '60 Days',
    },
    'f33d2i98': {
      'en': '90 Days',
      'ar': '90 Days',
    },
    'jsa4vu6e': {
      'en': 'Total_experience is required',
      'ar': 'مطلوب إجمالي الخبرة',
    },
    'qbroq6e3': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'm4usurtr': {
      'en': 'CTC is required',
      'ar': 'مطلوب CTC',
    },
    '0hh3b0po': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '171zlu8d': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Skills
  {
    'l8ded52i': {
      'en': 'Enter your skills here',
      'ar': 'أدخل مهاراتك هنا',
    },
    '1wb95i5e': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'fnen00j8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'mqmdyi4k': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Location-Pref
  {
    'wffj8zca': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'h8r1gk15': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'gnui0mq2': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'v4bzm4ig': {
      'en': 'india',
      'ar': 'india',
    },
    'a3lchti7': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    '8vvcu70d': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    'q5eeqwpx': {
      'en': 'Please select..',
      'ar': 'الرجاء الاختيار..',
    },
    'qi0y4xwb': {
      'en': 'Search for an item...',
      'ar': 'ابحث عن عنصر...',
    },
    'sa5o8p0n': {
      'en': 'Kuwait',
      'ar': 'Kuwait',
    },
    '29kmjmrx': {
      'en': 'Rasia',
      'ar': 'Rasia',
    },
    'u4tm288m': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Edit-Bio
  {
    '95ye1bpa': {
      'en': 'Describe yourself',
      'ar': 'وصف نفسك',
    },
    'scu4syvw': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'rmoekb5o': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '8epuigo6': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Onboard-Main5_WorkInitial
  {
    'rxalywuk': {
      'en': 'Currently Working here',
      'ar': 'أعمل حاليا هنا',
    },
    '7obyq8wi': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'wei341g9': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'gh39ubn7': {
      'en': 'No',
      'ar': 'No',
    },
    '6nzfbegz': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    'pkcqaurh': {
      'en': 'Next',
      'ar': 'التالي',
    },
    '53g42z5o': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Signin-Verification
  {
    'n75he6zy': {
      'en': 'Please enter the code sent to your phone number.',
      'ar': 'من فضلك أدخل الرمز المرسل إلى رقم هاتفك.',
    },
    'kuxt3tv0': {
      'en': 'Didn’t get the code? ',
      'ar': 'لم تحصل على الرمز؟',
    },
    'n21r2bke': {
      'en': 'Resend it',
      'ar': 'أعد إرساله',
    },
    'qnwf4zqc': {
      'en': 'Hello World',
      'ar': 'مرحبا بالعالم',
    },
    'xwej07wg': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'ywx91m6p': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'teny685m': {
      'en': 'Verify',
      'ar': 'يؤكد',
    },
    'b9akyyfc': {
      'en': 'Verify',
      'ar': 'يؤكد',
    },
    'nve48vvw': {
      'en': 'Or',
      'ar': 'أو',
    },
    'z2cwfqiz': {
      'en': 'Back to Login',
      'ar': 'العودة إلى تسجيل الدخول',
    },
    'q5yjgawx': {
      'en': 'Remember Password? ',
      'ar': 'تذكر كلمة المرور؟',
    },
    'iaj3kuvw': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
    },
    'et5q1ky0': {
      'en': 'OTP Verification',
      'ar': 'التحقق من OTP',
    },
    'ewhrwc17': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // AboutUs
  {
    'k8sjcpnz': {
      'en': 'Back to home',
      'ar': 'العودة إلى المنزل',
    },
    'btnbmiw8': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Terms
  {
    'lodi35uy': {
      'en': '1. Agreement to Terms',
      'ar': '1. الموافقة على الشروط',
    },
    'vxdo8sha': {
      'en':
          'By accessing or using our App, you agree to be bound by these Terms and Conditions and our Privacy Policy. If you do not agree to these Terms and Conditions, you may not use the App.',
      'ar':
          'من خلال الوصول إلى تطبيقنا أو استخدامه، فإنك توافق على الالتزام بهذه الشروط والأحكام وسياسة الخصوصية الخاصة بنا. إذا كنت لا توافق على هذه الشروط والأحكام، فلا يجوز لك استخدام التطبيق.',
    },
    'ro7w50zy': {
      'en': '2. Changes to Terms',
      'ar': '2. التغييرات على الشروط',
    },
    'bwt94nk1': {
      'en':
          'We reserve the right to modify these Terms and Conditions at any time, in our sole discretion. If we do so, we will notify you by posting the updated terms on the App. It is your responsibility to review these Terms and Conditions periodically.',
      'ar':
          'نحتفظ بالحق في تعديل هذه الشروط والأحكام في أي وقت، وفقًا لتقديرنا الخاص. وإذا فعلنا ذلك، فسنقوم بإخطارك عن طريق نشر الشروط المحدثة على التطبيق. وتقع على عاتقك مسؤولية مراجعة هذه الشروط والأحكام بشكل دوري.',
    },
    '0j2hhum7': {
      'en': '3. User Representations',
      'ar': '3. تمثيلات المستخدم',
    },
    '2lbs4x68': {
      'en': 'By using the App, you represent and warrant that:',
      'ar': 'عند استخدام التطبيق، فإنك تقر وتضمن ما يلي:',
    },
    'qqu8lr7t': {
      'en':
          '• All registration information you submit will be true, accurate, current, and complete.\n• You will maintain the accuracy of such information and promptly update such registration information as necessary.\n• You have the legal capacity and you agree to comply with these Terms and Conditions.\n• You are not a minor in the jurisdiction in which you reside.\n• You will not access the App through automated or non-human means, whether through a bot, script, or otherwise.\n• You will not use the App for any illegal or unauthorized purpose.\n• Your use of the App will not violate any applicable law or regulation.',
      'ar':
          '• يجب أن تكون جميع معلومات التسجيل التي تقدمها صحيحة ودقيقة وحديثة وكاملة.\n• يجب أن تحافظ على دقة هذه المعلومات وتحديث معلومات التسجيل هذه على الفور حسب الضرورة.\n• لديك القدرة القانونية وتوافق على الامتثال لهذه الشروط والأحكام.\n• أنت لست قاصرًا في الولاية القضائية التي تقيم فيها.\n• لن تتمكن من الوصول إلى التطبيق من خلال وسائل آلية أو غير بشرية، سواء من خلال روبوت أو برنامج نصي أو غير ذلك.\n• لن تستخدم التطبيق لأي غرض غير قانوني أو غير مصرح به.\n• لن ينتهك استخدامك للتطبيق أي قانون أو لائحة سارية.',
    },
    'sut6uxqw': {
      'en': '4. Prohibited Activities',
      'ar': '4. الأنشطة المحظورة',
    },
    'falk5g6d': {
      'en':
          'You may not access or use the App for any purpose other than that for which we make the App available. The App may not be used in connection with any commercial endeavors except those that are specifically endorsed or approved by us.\n\nAs a user of the App, you agree not to:',
      'ar':
          'لا يجوز لك الوصول إلى التطبيق أو استخدامه لأي غرض آخر غير الغرض الذي نوفر التطبيق من أجله. ولا يجوز استخدام التطبيق فيما يتعلق بأية مساعٍ تجارية باستثناء تلك التي نؤيدها أو نوافق عليها على وجه التحديد.\n\nبصفتك مستخدمًا للتطبيق، فإنك توافق على عدم:',
    },
    'micoox1l': {
      'en':
          '• Systematically retrieve data or other content from the App to create or compile, directly or indirectly, a collection, compilation, database, or directory without written permission from us.\n• Make any unauthorized use of the App, including collecting usernames and/or email addresses of users by electronic or other means for the purpose of sending unsolicited email, or creating user accounts by automated means or under false pretenses.\n• Use the App to advertise or offer to sell goods and services.\n• Circumvent, disable, or otherwise interfere with security-related features of the App, including features that prevent or restrict the use or copying of any Content or enforce limitations on the use of the App and/or the Content contained therein.\n• Engage in unauthorized framing of or linking to the App.\n• Trick, defraud, or mislead us and other users, especially in any attempt to learn sensitive account information such as user passwords.\n• Make improper use of our support services or submit false reports of abuse or misconduct.\nEngage in any automated use of the system, such as using scripts to send comments or messages, or using any data mining, robots, or similar data gathering and extraction tools.\n• Interfere with, disrupt, or create an undue burden on the App or the networks or services connected to the App.\n• Attempt to impersonate another user or person or use the username of another user.\n• Sell or otherwise transfer your profile.\nUse any information obtained from the App in order to harass, abuse, or harm another person.\n• Use the App as part of any effort to compete with us or otherwise use the App and/or the Content for any revenue-generating endeavor or commercial enterprise.\n• Decipher, decompile, disassemble, or reverse engineer any of the software comprising or in any way making up a part of the App.\n• Attempt to bypass any measures of the App designed to prevent or restrict access to the App, or any portion of the App.\n• Harass, annoy, intimidate, or threaten any of our employees or agents engaged in providing any portion of the App to you.\n• Delete the copyright or other proprietary rights notice from any Content.\n• Copy or adapt the App’s software, including but not limited to Flash, PHP, HTML, JavaScript, or other code.\n• Upload or transmit (or attempt to upload or to transmit) viruses, Trojan horses, or other material that interferes with any party’s uninterrupted use and enjoyment of the App or modifies, impairs, disrupts, alters, or interferes with the use, features, functions, operation, or maintenance of the App.\n• Upload or transmit (or attempt to upload or to transmit) any material that acts as a passive or active information collection or transmission mechanism, including without limitation, clear graphics interchange formats (“gifs”), 1×1 pixels, web bugs, cookies, or other similar devices (sometimes referred to as “spyware” or “passive collection mechanisms” or “pcms”).\n• Except as may be the result of standard search engine or Internet browser usage, use, launch, develop, or distribute any automated system, including without limitation, any spider, robot, cheat utility, scraper, or offline reader that accesses the App, or using or launching any unauthorized script or other software.\n• Disparage, tarnish, or otherwise harm, in our opinion, us and/or the App.\n• Use the App in a manner inconsistent with any applicable laws or regulations.',
      'ar':
          '• استرداد البيانات أو أي محتوى آخر بشكل منهجي من التطبيق لإنشاء أو تجميع مجموعة أو تجميع أو قاعدة بيانات أو دليل بشكل مباشر أو غير مباشر دون إذن كتابي منا.\n• استخدام التطبيق بشكل غير مصرح به، بما في ذلك جمع أسماء المستخدمين و/أو عناوين البريد الإلكتروني للمستخدمين عن طريق الوسائل الإلكترونية أو غيرها لغرض إرسال بريد إلكتروني غير مرغوب فيه، أو إنشاء حسابات مستخدمين بوسائل آلية أو تحت ذرائع كاذبة.\n• استخدام التطبيق للإعلان عن السلع والخدمات أو عرضها للبيع.\n• التحايل على ميزات الأمان في التطبيق أو تعطيلها أو التدخل فيها بأي شكل من الأشكال، بما في ذلك الميزات التي تمنع أو تقيد استخدام أو نسخ أي محتوى أو تفرض قيودًا على استخدام التطبيق و/أو المحتوى الوارد فيه.\n• المشاركة في تأطير أو ربط التطبيق بشكل غير مصرح به.\n• خداعنا أو الاحتيال علينا أو تضليلنا والمستخدمين الآخرين، وخاصة في أي محاولة لمعرفة معلومات حساب حساسة مثل كلمات مرور المستخدم.\n• الاستخدام غير اللائق لخدمات الدعم لدينا أو تقديم تقارير كاذبة عن إساءة الاستخدام أو سوء السلوك.\nالمشاركة في أي استخدام آلي للنظام، مثل استخدام البرامج النصية لإرسال التعليقات أو الرسائل، أو استخدام أي أدوات استخراج بيانات أو روبوتات أو أدوات مماثلة لجمع البيانات واستخراجها.\n• التدخل في التطبيق أو الشبكات أو الخدمات المتصلة بالتطبيق أو تعطيلها أو إنشاء عبء غير مبرر عليها.\n• محاولة انتحال شخصية مستخدم أو شخص آخر أو استخدام اسم مستخدم لمستخدم آخر.\n• بيع ملفك الشخصي أو نقله بأي شكل آخر.\n\nاستخدام أي معلومات تم الحصول عليها من التطبيق بهدف مضايقة أو إساءة معاملة أو إيذاء شخص آخر.\n• استخدام التطبيق كجزء من أي جهد للتنافس معنا أو استخدام التطبيق و/أو المحتوى بأي شكل آخر لأي مسعى مدر للدخل أو مشروع تجاري.\n• فك شفرة أو تفكيك أو تجميع أو هندسة عكسية لأي من البرامج التي تتكون منها أو تشكل جزءًا من التطبيق بأي شكل من الأشكال.\n• محاولة تجاوز أي تدابير للتطبيق تهدف إلى منع أو تقييد الوصول إلى التطبيق أو أي جزء من التطبيق.\n• مضايقة أو إزعاج أو ترهيب أو تهديد أي من موظفينا أو وكلائنا المشاركين في تقديم أي جزء من التطبيق إليك.\n• حذف إشعار حقوق الطبع والنشر أو حقوق الملكية الأخرى من أي محتوى.\n• نسخ أو تعديل برنامج التطبيق، بما في ذلك على سبيل المثال لا الحصر Flash أو PHP أو HTML أو JavaScript أو أي كود آخر.\n• تحميل أو إرسال (أو محاولة تحميل أو إرسال) الفيروسات أو أحصنة طروادة أو أي مواد أخرى تتداخل مع الاستخدام المتواصل لأي طرف والاستمتاع بالتطبيق أو تعديل أو إضعاف أو تعطيل أو تغيير أو التدخل في استخدام التطبيق أو ميزاته أو وظائفه أو تشغيله أو صيانته.\n• تحميل أو إرسال (أو محاولة تحميل أو إرسال) أي مادة تعمل كآلية لجمع أو إرسال معلومات سلبية أو نشطة، بما في ذلك على سبيل المثال لا الحصر، تنسيقات تبادل الرسومات الواضحة (\"صور متحركة\")، أو بكسل 1×1، أو أخطاء الويب، أو ملفات تعريف الارتباط، أو أجهزة مماثلة أخرى (يشار إليها أحيانًا باسم \"برامج التجسس\" أو \"آليات التجميع السلبية\" أو \"أجهزة الكمبيوتر الشخصية\").\n• باستثناء ما قد يكون نتيجة لاستخدام محرك بحث قياسي أو متصفح إنترنت، أو استخدام أو تشغيل أو تطوير أو توزيع أي نظام آلي، بما في ذلك على سبيل المثال لا الحصر، أي عنكبوت أو روبوت أو أداة غش أو كاشط أو قارئ غير متصل بالإنترنت يصل إلى التطبيق، أو استخدام أو تشغيل أي نص برمجي غير مصرح به أو برنامج آخر.\n• تشويه سمعتنا و/أو التطبيق أو تشويه سمعتنا أو إلحاق الضرر بنا بأي شكل آخر، في رأينا.\n• استخدام التطبيق بطريقة تتعارض مع أي قوانين أو لوائح سارية.',
    },
    '8j5vd8vk': {
      'en': '5. User Generated Contributions',
      'ar': '5. مساهمات المستخدم',
    },
    'sbjxk854': {
      'en':
          'The App may invite you to chat, contribute to, or participate in blogs, message boards, online forums, and other functionality, and may provide you with the opportunity to create, submit, post, display, transmit, perform, publish, distribute, or broadcast content and materials to us or on the App, including but not limited to text, writings, video, audio, photographs, graphics, comments, suggestions, or personal information or other material (collectively, \"Contributions\"). Contributions may be viewable by other users of the App and through third-party websites.\n\nWhen you create or make available any Contributions, you thereby represent and warrant that:',
      'ar':
          'قد يدعوك التطبيق للدردشة أو المساهمة أو المشاركة في المدونات ولوحات الرسائل والمنتديات عبر الإنترنت والوظائف الأخرى، وقد يوفر لك الفرصة لإنشاء أو إرسال أو نشر أو عرض أو إرسال أو أداء أو نشر أو توزيع أو بث محتوى ومواد إلينا أو على التطبيق، بما في ذلك على سبيل المثال لا الحصر النصوص أو الكتابات أو مقاطع الفيديو أو الصوت أو الصور أو الرسومات أو التعليقات أو الاقتراحات أو المعلومات الشخصية أو المواد الأخرى (يُشار إليها مجتمعة باسم \"المساهمات\"). قد يتمكن مستخدمون آخرون للتطبيق ومن خلال مواقع ويب تابعة لجهات خارجية من عرض المساهمات.\n\nعندما تقوم بإنشاء أو توفير أي مساهمات، فإنك بذلك تمثل وتضمن ما يلي:',
    },
    'sincyzfs': {
      'en':
          '• The creation, distribution, transmission, public display, or performance, and the accessing, downloading, or copying of your Contributions do not and will not infringe the proprietary rights, including but not limited to the copyright, patent, trademark, trade secret, or moral rights of any third party.\n• You are the creator and owner of or have the necessary licenses, rights, consents, releases, and permissions to use and to authorize us, the App, and other users of the App to use your Contributions in any manner contemplated by the App and these Terms and Conditions.\n• You have the written consent, release, and/or permission of each and every identifiable individual person in your Contributions to use the name or likeness of each and every such identifiable individual person to enable inclusion and use of your Contributions in any manner contemplated by the App and these Terms and Conditions.\n• Your Contributions are not false, inaccurate, or misleading.\n• Your Contributions are not unsolicited or unauthorized advertising, promotional materials, pyramid schemes, chain letters, spam, mass mailings, or other forms of solicitation.\n• Your Contributions are not obscene, lewd, lascivious, filthy, violent, harassing, libelous, slanderous, or otherwise objectionable (as determined by us).\n• Your Contributions do not ridicule, mock, disparage, intimidate, or abuse anyone.\n• Your Contributions are not used to harass or threaten (in the legal sense of those terms) any other person and to promote violence against a specific person or class of people.\n• Your Contributions do not violate any applicable law, regulation, or rule.\n• Your Contributions do not violate the privacy or publicity rights of any third party.\n• Your Contributions do not contain any material that solicits personal information from anyone under the age of 18 or exploits people under the age of 18 in a sexual or violent manner.\n• Your Contributions do not violate any federal or state law concerning child pornography, or otherwise intended to protect the health or well-being of minors.\n• Your Contributions do not include any offensive comments that are connected to race, national origin, gender, sexual preference, or physical handicap.\n• Your Contributions do not otherwise violate, or link to material that violates, any provision of these Terms and Conditions, or any applicable law or regulation.\n\nAny use of the App in violation of the foregoing violates these Terms and Conditions and may result in, among other things, termination or suspension of your rights to use the App.',
      'ar':
          '• إن إنشاء مساهماتك أو توزيعها أو إرسالها أو عرضها علنًا أو أدائها أو الوصول إليها أو تنزيلها أو نسخها لا ينتهك ولن ينتهك حقوق الملكية، بما في ذلك على سبيل المثال لا الحصر حقوق الطبع والنشر أو براءات الاختراع أو العلامات التجارية أو الأسرار التجارية أو الحقوق المعنوية لأي طرف ثالث.\n• أنت المنشئ والمالك أو لديك التراخيص والحقوق والموافقات والإفراجات والأذونات اللازمة لاستخدام مساهماتك وتفويضنا، والتطبيق، والمستخدمين الآخرين للتطبيق لاستخدامها بأي طريقة يتصورها التطبيق وهذه الشروط والأحكام.\n• لديك موافقة كتابية وإفراج و/أو إذن من كل فرد يمكن التعرف عليه في مساهماتك لاستخدام اسم أو صورة كل فرد يمكن التعرف عليه لتمكين إدراج واستخدام مساهماتك بأي طريقة يتصورها التطبيق وهذه الشروط والأحكام.\n• مساهماتك ليست كاذبة أو غير دقيقة أو مضللة.\n• لا تعتبر مساهماتك إعلانات غير مرغوب فيها أو غير مصرح بها، أو مواد ترويجية، أو مخططات هرمية، أو رسائل متسلسلة، أو رسائل بريد عشوائي، أو رسائل بريدية جماعية، أو أشكال أخرى من التحريض.\n• لا تعتبر مساهماتك فاحشة أو بذيئة أو فاضحة أو قذرة أو عنيفة أو مضايقة أو تشهيرية أو قذفية أو غير مقبولة (كما نحدد).\n• لا تسخر مساهماتك من أي شخص أو تسخر منه أو تنتقص منه أو تخيفه أو تسيء إليه.\n• لا تُستخدم مساهماتك لمضايقة أو تهديد أي شخص آخر (بالمعنى القانوني لهذه المصطلحات) وتشجيع العنف ضد شخص أو فئة معينة من الناس.\n• لا تنتهك مساهماتك أي قانون أو لائحة أو قاعدة سارية.\n• لا تنتهك مساهماتك خصوصية أو حقوق الدعاية لأي طرف ثالث.\n• لا تحتوي مساهماتك على أي مادة تطلب معلومات شخصية من أي شخص يقل عمره عن 18 عامًا أو تستغل الأشخاص الذين تقل أعمارهم عن 18 عامًا بطريقة جنسية أو عنيفة.\n• لا تنتهك مساهماتك أي قانون فيدرالي أو ولائي يتعلق باستغلال الأطفال في المواد الإباحية، أو تهدف بطريقة أخرى إلى حماية صحة أو سلامة القاصرين.\n• لا تتضمن مساهماتك أي تعليقات مسيئة مرتبطة بالعرق أو الأصل القومي أو الجنس أو التفضيل الجنسي أو الإعاقة الجسدية.\n• لا تنتهك مساهماتك بطريقة أخرى، أو ترتبط بمواد تنتهك، أي حكم من أحكام هذه الشروط والأحكام، أو أي قانون أو لائحة سارية.\n\nأي استخدام للتطبيق ينتهك ما سبق ينتهك هذه الشروط والأحكام وقد يؤدي، من بين أمور أخرى، إلى إنهاء أو تعليق حقوقك في استخدام التطبيق.',
    },
    '518dorc3': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Privacy_policy
  {
    'vmlbwtoi': {
      'en': '1. Introduction',
      'ar': '1. المقدمة',
    },
    '5af34cdm': {
      'en':
          'Talent Tribe is committed to protecting your privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application (the \"App\"). Please read this Privacy Policy carefully. If you do not agree with the terms of this Privacy Policy, please do not access the App.',
      'ar':
          'تلتزم Talent Tribe بحماية خصوصيتك. تشرح سياسة الخصوصية هذه كيفية جمع معلوماتك واستخدامها والإفصاح عنها وحمايتها عند استخدام تطبيق الهاتف المحمول الخاص بنا (\"التطبيق\"). يرجى قراءة سياسة الخصوصية هذه بعناية. إذا كنت لا توافق على شروط سياسة الخصوصية هذه، يرجى عدم الوصول إلى التطبيق.',
    },
    'vs7yrkqz': {
      'en': '2. Information We Collect',
      'ar': '2. المعلومات التي نجمعها',
    },
    '2r5e94vc': {
      'en':
          'We may collect information about you in a variety of ways. The information we may collect via the App includes:',
      'ar':
          'يجوز لنا جمع معلومات عنك بعدة طرق. وتتضمن المعلومات التي يجوز لنا جمعها عبر التطبيق ما يلي:',
    },
    'g20swy8e': {
      'en': 'Personal Data: ',
      'ar': 'البيانات الشخصية:',
    },
    'lovls9ac': {
      'en':
          'Personally identifiable information, such as your name, shipping address, email address, and telephone number, and demographic information, such as your age, gender, hometown, and interests, that you voluntarily give to us when you register with the App or when you choose to participate in various activities related to the App.',
      'ar':
          'المعلومات الشخصية القابلة للتعريف، مثل اسمك وعنوان الشحن وعنوان البريد الإلكتروني ورقم الهاتف، والمعلومات الديموغرافية، مثل عمرك وجنسك ومسقط رأسك واهتماماتك، التي تقدمها لنا طواعية عند التسجيل في التطبيق أو عندما تختار المشاركة في أنشطة مختلفة تتعلق بالتطبيق.',
    },
    '63ozqli8': {
      'en': 'Derivative Data: ',
      'ar': 'البيانات المشتقة:',
    },
    'gl22tmlq': {
      'en':
          'Information our servers automatically collect when you access the App, such as your IP address, your browser type, your operating system, your access times, and the pages you have viewed directly before and after accessing the App.',
      'ar':
          'المعلومات التي تجمعها خوادمنا تلقائيًا عند وصولك إلى التطبيق، مثل عنوان IP الخاص بك، ونوع المتصفح، ونظام التشغيل الخاص بك، وأوقات وصولك، والصفحات التي شاهدتها مباشرة قبل وبعد الوصول إلى التطبيق.',
    },
    'l8he9owu': {
      'en': 'Financial Data: ',
      'ar': 'البيانات المالية:',
    },
    'ktchgrq0': {
      'en':
          'Financial information, such as data related to your payment method (e.g., valid credit card number, card brand, expiration date) that we may collect when you purchase, order, return, exchange, or request information about our services from the App.',
      'ar':
          'المعلومات المالية، مثل البيانات المتعلقة بطريقة الدفع الخاصة بك (على سبيل المثال، رقم بطاقة الائتمان الصالحة، وعلامة البطاقة التجارية، وتاريخ انتهاء الصلاحية) التي قد نجمعها عند شرائك أو طلبك أو إرجاعك أو استبدالك أو طلب معلومات حول خدماتنا من التطبيق.',
    },
    '2dyuir8o': {
      'en': 'Mobile Device Data: ',
      'ar': 'بيانات الجهاز المحمول:',
    },
    'vnmi7lsq': {
      'en':
          'Device information, such as your mobile device ID, model, and manufacturer, and information about the location of your device, if you access the App from a mobile device.',
      'ar':
          'معلومات الجهاز، مثل معرف جهازك المحمول والطراز والشركة المصنعة، ومعلومات حول موقع جهازك، إذا قمت بالوصول إلى التطبيق من جهاز محمول.',
    },
    'yy7aedm5': {
      'en': 'Third-Party Data: ',
      'ar': 'بيانات الطرف الثالث:',
    },
    'fneooq11': {
      'en':
          'Information from third parties, such as personal information or network friends, if you connect your account to the third party and grant the App permission to access this information.',
      'ar':
          'المعلومات من أطراف ثالثة، مثل المعلومات الشخصية أو أصدقاء الشبكة، إذا قمت بربط حسابك بالطرف الثالث ومنحت التطبيق الإذن للوصول إلى هذه المعلومات.',
    },
    '07z8wiga': {
      'en': '3. Use of Your Information',
      'ar': '3. استخدام معلوماتك',
    },
    'apnfwqae': {
      'en':
          'Having accurate information about you permits us to provide you with a smooth, efficient, and customized experience. Specifically, we may use information collected about you via the App to:',
      'ar':
          'إن الحصول على معلومات دقيقة عنك يسمح لنا بتزويدك بتجربة سلسة وفعالة ومخصصة. على وجه التحديد، قد نستخدم المعلومات التي تم جمعها عنك عبر التطبيق من أجل:',
    },
    'cdv6782d': {
      'en':
          '• Create and manage your account.\n• Process your transactions.\n• Send you a confirmation of your transactions.\n• Provide you with customer support.\n• Send you push notifications regarding your account or the App.\n• Enable user-to-user communications.\n• Fulfill and manage your orders.\n• Request feedback and contact you about your use of the App.\n• Resolve disputes and troubleshoot problems.\n• Prevent fraudulent transactions, monitor against theft, and protect against criminal activity.\n• Generate a personal profile about you to make future visits to the App more personalized.\n• Increase the efficiency and operation of the App.\n• Monitor and analyze usage and trends to improve your experience with the App.\n• Notify you of updates to the App.\n• Perform other business activities as needed.',
      'ar':
          '• إنشاء وإدارة حسابك.\n• معالجة معاملاتك.\n• إرسال تأكيد لمعاملاتك.\n• تزويدك بدعم العملاء.\n• إرسال إشعارات فورية إليك بخصوص حسابك أو التطبيق.\n• تمكين الاتصالات بين المستخدمين.\n• تنفيذ وإدارة طلباتك.\n• طلب الملاحظات والتواصل معك بشأن استخدامك للتطبيق.\n• حل النزاعات واستكشاف المشكلات وإصلاحها.\n• منع المعاملات الاحتيالية، والمراقبة ضد السرقة، والحماية من الأنشطة الإجرامية.\n• إنشاء ملف تعريف شخصي عنك لجعل الزيارات المستقبلية للتطبيق أكثر تخصيصًا.\n• زيادة كفاءة التطبيق وتشغيله.\n• مراقبة وتحليل الاستخدام والاتجاهات لتحسين تجربتك مع التطبيق.\n• إخطارك بالتحديثات التي تطرأ على التطبيق.\n• تنفيذ أنشطة تجارية أخرى حسب الحاجة.',
    },
    '13hi5chr': {
      'en': '4. Disclosure of Your Information',
      'ar': '4. الكشف عن معلوماتك',
    },
    'vclgjb32': {
      'en':
          'We may share information we have collected about you in certain situations. Your information may be disclosed as follows:',
      'ar':
          'يجوز لنا مشاركة المعلومات التي جمعناها عنك في مواقف معينة. وقد يتم الكشف عن معلوماتك على النحو التالي:',
    },
    'fe68h7uj': {
      'en': '• By Law or to Protect Rights: ',
      'ar': '• بموجب القانون أو لحماية الحقوق:',
    },
    'mq5kzdmz': {
      'en':
          'If we believe the release of information about you is necessary to respond to legal process, to investigate or remedy potential violations of our policies, or to protect the rights, property, and safety of others, we may share your information as permitted or required by any applicable law, rule, or regulation.',
      'ar':
          'إذا اعتقدنا أن إصدار معلومات عنك ضروري للرد على عملية قانونية، أو للتحقيق في الانتهاكات المحتملة لسياساتنا أو علاجها، أو لحماية حقوق الآخرين وممتلكاتهم وسلامتهم، فقد نشارك معلوماتك حسبما تسمح به أو تقتضيه أي قوانين أو قواعد أو لوائح سارية.',
    },
    'uq12y0xx': {
      'en': '• Business Transfers: ',
      'ar': '• نقل الأعمال:',
    },
    '1sz3pq1k': {
      'en':
          'We may share or transfer your information in connection with, or during negotiations of, any merger, sale of company assets, financing, or acquisition of all or a portion of our business to another company.',
      'ar':
          'يجوز لنا مشاركة معلوماتك أو نقلها فيما يتعلق بأي اندماج أو بيع لأصول الشركة أو تمويل أو استحواذ على كل أو جزء من أعمالنا لشركة أخرى أو أثناء المفاوضات بشأنها.',
    },
    'll9vbhac': {
      'en': '• Third-Party Service Providers: ',
      'ar': '• مقدمو الخدمات التابعون لجهات خارجية:',
    },
    'wfirczr5': {
      'en':
          'We may share your information with third parties that perform services for us or on our behalf, including payment processing, data analysis, email delivery, hosting services, customer service, and marketing assistance.',
      'ar':
          'يجوز لنا مشاركة معلوماتك مع أطراف ثالثة تؤدي خدمات لنا أو نيابة عنا، بما في ذلك معالجة الدفع، وتحليل البيانات، وتسليم البريد الإلكتروني، وخدمات الاستضافة، وخدمة العملاء، والمساعدة التسويقية.',
    },
    'dn77zqqt': {
      'en': '• Marketing Communications: ',
      'ar': '• اتصالات التسويق:',
    },
    'pnq7ov08': {
      'en':
          'With your consent, or with an opportunity for you to withdraw consent, we may share your information with third parties for marketing purposes, as permitted by law.',
      'ar':
          'بموافقتك، أو مع إتاحة الفرصة لك لسحب الموافقة، يجوز لنا مشاركة معلوماتك مع أطراف ثالثة لأغراض التسويق، حسبما يسمح به القانون.',
    },
    'dzk9ukiq': {
      'en': '• Interactions with Other Users: ',
      'ar': '• التفاعلات مع المستخدمين الآخرين:',
    },
    'xjgn880w': {
      'en':
          'If you interact with other users of the App, those users may see your name, profile photo, and descriptions of your activity, including sending invitations to other users, chatting with other users, liking posts, and following blogs.',
      'ar':
          'إذا تفاعلت مع مستخدمين آخرين للتطبيق، فقد يرى هؤلاء المستخدمون اسمك وصورة ملفك الشخصي وأوصاف أنشطتك، بما في ذلك إرسال دعوات إلى مستخدمين آخرين والدردشة مع مستخدمين آخرين والإعجاب بالمشاركات ومتابعة المدونات.',
    },
    'jtwe67wf': {
      'en': '• Online Postings: ',
      'ar': '• المنشورات عبر الإنترنت:',
    },
    'k88i7e8k': {
      'en':
          'When you post comments, contributions, or other content to the App, your posts may be viewed by all users and may be publicly distributed outside the App in perpetuity.',
      'ar':
          'عندما تنشر تعليقات أو مساهمات أو محتوى آخر على التطبيق، قد يتمكن جميع المستخدمين من مشاهدة منشوراتك وقد يتم توزيعها علنًا خارج التطبيق إلى الأبد.',
    },
    '4qc8iduw': {
      'en': '• Third-Party Advertisers: ',
      'ar': '• المعلنون من جهات خارجية:',
    },
    '0f084tlf': {
      'en':
          'We may use third-party advertising companies to serve ads when you visit the App. These companies may use information about your visits to the App and other websites that are contained in web cookies to provide advertisements about goods and services of interest to you.',
      'ar':
          'يجوز لنا الاستعانة بشركات إعلانية تابعة لجهات خارجية لتقديم الإعلانات عند زيارتك للتطبيق. يجوز لهذه الشركات استخدام المعلومات المتعلقة بزياراتك للتطبيق ومواقع الويب الأخرى الموجودة في ملفات تعريف الارتباط على الويب لتقديم إعلانات حول السلع والخدمات التي تهمك.',
    },
    'xz00gy9t': {
      'en': '5. Security of Your Information',
      'ar': '5. أمان معلوماتك',
    },
    'unecb3x9': {
      'en':
          'We use administrative, technical, and physical security measures to help protect your personal information. While we have taken reasonable steps to secure the personal information you provide to us, please be aware that despite our efforts, no security measures are perfect or impenetrable, and no method of data transmission can be guaranteed against any interception or other type of misuse.',
      'ar':
          'نحن نستخدم تدابير أمنية إدارية وفنية ومادية للمساعدة في حماية معلوماتك الشخصية. وفي حين أننا اتخذنا خطوات معقولة لتأمين المعلومات الشخصية التي تقدمها لنا، يرجى العلم أنه على الرغم من جهودنا، لا توجد تدابير أمنية مثالية أو غير قابلة للاختراق، ولا يمكن ضمان أي طريقة لنقل البيانات ضد أي اعتراض أو أي نوع آخر من سوء الاستخدام.',
    },
    'pih9fswa': {
      'en': '6. Policy for Children',
      'ar': '6. سياسة خاصة بالأطفال',
    },
    'kvwv4a1f': {
      'en':
          'We do not knowingly solicit information from or market to children under the age of 13. If we learn that we have collected personal information from a child under age 13 without verification of parental consent, we will delete that information as quickly as possible. If you believe we might have any information from or about a child under 13, please contact us.',
      'ar':
          'لا نقوم عمدًا بطلب معلومات من الأطفال دون سن 13 عامًا أو تسويق منتجاتهم لهم. وإذا علمنا أننا جمعنا معلومات شخصية من طفل دون سن 13 عامًا دون التحقق من موافقة الوالدين، فسنقوم بحذف هذه المعلومات في أسرع وقت ممكن. إذا كنت تعتقد أننا قد نمتلك أي معلومات من أو عن طفل دون سن 13 عامًا، فيرجى الاتصال بنا.',
    },
    'zksf73is': {
      'en': '7. Changes to This Privacy Policy',
      'ar': '7. التغييرات على سياسة الخصوصية هذه',
    },
    '8ev4mj4o': {
      'en':
          'We may update this Privacy Policy from time to time in order to reflect, for example, changes to our practices or for other operational, legal, or regulatory reasons.',
      'ar':
          'قد نقوم بتحديث سياسة الخصوصية هذه من وقت لآخر لتعكس، على سبيل المثال، التغييرات التي تطرأ على ممارساتنا أو لأسباب تشغيلية أو قانونية أو تنظيمية أخرى.',
    },
    'r8kx8l7n': {
      'en': '8. Contact Us',
      'ar': '8. اتصل بنا',
    },
    '1tf6bph5': {
      'en':
          'If you have questions or comments about this Privacy Policy, please contact us at:',
      'ar':
          'إذا كانت لديك أسئلة أو تعليقات حول سياسة الخصوصية هذه، يرجى الاتصال بنا على:',
    },
    'bwmawec0': {
      'en': 'Talent Tribe',
      'ar': 'قبيلة المواهب',
    },
    'ptbg3x5u': {
      'en': 'team@talentribekw.com',
      'ar': 'الفريق@talentribekw.com',
    },
    '3lczat08': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // User-PDF
  {
    '1x8ciaq0': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // Main
  {
    'm7s1xf8p': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // SignupVerification
  {
    'dp617qgi': {
      'en': 'Verify Your Mobile Number',
      'ar': '',
    },
    '0iuc5ycy': {
      'en':
          'Enter the 6-digit code sent to your \n\"Whatsapp\" to continue your purchase.',
      'ar': '',
    },
    'ec75pd0x': {
      'en': 'Verify and Continue',
      'ar': '',
    },
    'w7eax519': {
      'en': 'Resend code in ',
      'ar': '',
    },
    'fokt9jwz': {
      'en': ' sec',
      'ar': '',
    },
    'hgulgvdq': {
      'en': 'Resend OTP',
      'ar': '',
    },
    '80eaprfp': {
      'en': 'Already have an account ? ',
      'ar': '',
    },
    'r3cvt4gc': {
      'en': 'Login',
      'ar': '',
    },
    '2gw76cn3': {
      'en': 'Field is required',
      'ar': 'البريد الإلكتروني مطلوب',
    },
    '9spcpbsd': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'xcwl20wu': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'l7oavkaq': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ya49nmds': {
      'en': 'Field is required',
      'ar': 'كلمة المرور مطلوبة',
    },
    'ynsx2e73': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'jn3qdrjp': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'ezvxk3gv': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ef8ajz0n': {
      'en': 'OTP Verfication',
      'ar': 'إنشاء حساب',
    },
    '1g2u189d': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // phone
  {
    '1jcsr2hx': {
      'en': 'Phone',
      'ar': '',
    },
    'ju88mihr': {
      'en': 'Please enter your whatsApp number to get otp',
      'ar': '',
    },
    'pevhhbs2': {
      'en': 'Please select...',
      'ar': '',
    },
    'zjpfr458': {
      'en': 'Search...',
      'ar': '',
    },
    'ytp21n9s': {
      'en': 'Enter your mobile number',
      'ar': '',
    },
    'hw0o7s81': {
      'en': 'Get OTP',
      'ar': '',
    },
    'xp6iwqs8': {
      'en': 'Please enter mobile number',
      'ar': '',
    },
    'el75mg8q': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    'mrdumrea': {
      'en': 'OTP Verfication',
      'ar': 'إنشاء حساب',
    },
    '6i0w9uwm': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
  // profiledetails
  {
    'xq9ubi7l': {
      'en':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lectus id commodo egestas metus interdum dolor.',
      'ar':
          'لوريم إيبسوم دولور سيت أميت، consectetur adipiscing إيليت. Lectus id commodo egestas metus interdum dolor.',
    },
  },
  // language
  {
    'hsew4fhg': {
      'en': 'Read',
      'ar': 'Read',
    },
    'm1tf6sdf': {
      'en': 'Write',
      'ar': 'Write',
    },
    'ndvefedf': {
      'en': 'Speak',
      'ar': 'Speak',
    },
  },
  // socials
  {
    'phhyemxd': {
      'en': 'Google',
      'ar': 'Google',
    },
    'sq8uhfaz': {
      'en': 'Apple',
      'ar': 'Apple',
    },
  },
  // Edit-Work-Comp
  {
    'qeih1j7z': {
      'en': ' *',
      'ar': '*',
    },
    'nmbihkp7': {
      'en': 'Designation',
      'ar': 'تعيين',
    },
    'y09tsgdo': {
      'en': ' *',
      'ar': '*',
    },
    'l9k9frl9': {
      'en': 'Company',
      'ar': 'شركة',
    },
    'qcrju9qa': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'ave5kgt4': {
      'en': 'No',
      'ar': 'No',
    },
    'ktk1mxfb': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    '3j5bz5fa': {
      'en': ' *',
      'ar': '*',
    },
    'ek03128c': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    'xrjzfr4c': {
      'en': 'No. of days..',
      'ar': 'عدد الأيام..',
    },
    '6x30jmj4': {
      'en': 'We will use this data to give you a \nbetter job for you.',
      'ar': 'سوف نستخدم هذه البيانات لنقدم لك وظيفة أفضل.',
    },
    'akpq7219': {
      'en': 'Designation is required',
      'ar': 'التعيين مطلوب',
    },
    '9a2raql5': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'srtcdw8t': {
      'en': 'Company is required',
      'ar': 'الشركة مطلوبة',
    },
    '67n0l5lw': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'lk618yyj': {
      'en': 'Notice Period is required',
      'ar': 'يجب أن تكون هناك فترة إشعار',
    },
    'adxnrzsf': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
  },
  // Edit-Education-Comp
  {
    'xvsmdz7c': {
      'en': ' *',
      'ar': '*',
    },
    'lqltzqql': {
      'en': 'University',
      'ar': 'جامعة',
    },
    'm322gdvs': {
      'en': ' *',
      'ar': '*',
    },
    'q08b4bzx': {
      'en': 'Course',
      'ar': 'دورة',
    },
    '3qlnet99': {
      'en': 'Select here..',
      'ar': 'إختر هنا..',
    },
    '72ohelrn': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    'klpoh8p2': {
      'en': 'Secondary Education',
      'ar': '12th',
    },
    'xfzg4x00': {
      'en': 'Diploma Level',
      'ar': 'UG',
    },
    'zws62q92': {
      'en': 'Master Degree',
      'ar': 'PG',
    },
    'reocdxwn': {
      'en': 'Doctorate',
      'ar': 'PhD',
    },
    'gqaru7m8': {
      'en': ' *',
      'ar': '*',
    },
    'ugxwk8q0': {
      'en': 'Percentage/CGPA',
      'ar': 'النسبة المئوية/المعدل التراكمي',
    },
    'spnv5sew': {
      'en': 'Institute Name is required',
      'ar': 'اسم المعهد مطلوب',
    },
    'eq7vi0j2': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'eu7kwujt': {
      'en': 'Course is required',
      'ar': 'الدورة مطلوبة',
    },
    'edd47tff': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'bczskex9': {
      'en': 'CGPA/Percentage is required',
      'ar': 'المعدل التراكمي/النسبة المئوية مطلوبة',
    },
    'rhxy26mg': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
  },
  // AppVersion_PopUpAndroid
  {
    'q216f58a': {
      'en': 'Update Required!',
      'ar': 'التحديث مطلوب!',
    },
    '28ftcctz': {
      'en': 'Talent Tribe',
      'ar': 'Talent Tribe',
    },
    'j2fcj7vs': {
      'en':
          'We have launched a new and improved app. Please update to continue using the app.',
      'ar':
          'لقد أطلقنا تطبيقًا جديدًا ومُحسَّنًا. يُرجى التحديث لمواصلة استخدام التطبيق.',
    },
    'k7pscg61': {
      'en': 'Release Notes',
      'ar': 'ملاحظات الإصدار',
    },
    'dnf7d6e8': {
      'en': 'Update',
      'ar': 'تحديث',
    },
  },
  // AppVersion_PopUpIOS
  {
    'ohjrqa3d': {
      'en': 'Update Required!',
      'ar': 'التحديث مطلوب!',
    },
    '6mb0rnp3': {
      'en': 'Talent Tribe',
      'ar': 'Talent Tribe',
    },
    'euvckek3': {
      'en':
          'We have launched a new and improved app. Please update to continue using the app.',
      'ar':
          'لقد أطلقنا تطبيقًا جديدًا ومُحسَّنًا. يُرجى التحديث لمواصلة استخدام التطبيق.',
    },
    '52fvrdtu': {
      'en': 'Release Notes',
      'ar': 'ملاحظات الإصدار',
    },
    'cf2bu236': {
      'en': 'Install Now',
      'ar': 'قم بالتثبيت الآن',
    },
  },
  // WorkDetailsPopup
  {
    'v06w6zce': {
      'en': 'Total Experience',
      'ar': 'الخبرة الكلية',
    },
    'ivp0iz4e': {
      'en': 'Select...',
      'ar': 'يختار...',
    },
    '2ptuj029': {
      'en': 'Search...',
      'ar': 'يبحث...',
    },
    '26blcjui': {
      'en': '30 Days',
      'ar': '30 Days',
    },
    '76i5lzu6': {
      'en': '60 Days',
      'ar': '60 Days',
    },
    'q14lkolt': {
      'en': '90 Days',
      'ar': '90 Days',
    },
    'im1i9db1': {
      'en': 'Immediate',
      'ar': 'Immediate',
    },
    '48l9pv1b': {
      'en': 'Current CTC',
      'ar': 'CTC الحالي -',
    },
  },
  // Add-Work-Comp
  {
    '93bh9ls7': {
      'en': ' *',
      'ar': '*',
    },
    'm1e41pr2': {
      'en': 'Designation',
      'ar': 'تعيين',
    },
    'jbfo9x8v': {
      'en': ' *',
      'ar': '*',
    },
    'a2bnazr5': {
      'en': 'Company',
      'ar': 'شركة',
    },
    '9aaj9duf': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'j1zdeh4d': {
      'en': 'Yes',
      'ar': 'Yes',
    },
    'htw3vbjj': {
      'en': 'No',
      'ar': 'No',
    },
    '04q6r9rk': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    'ujqr6w39': {
      'en': ' *',
      'ar': '*',
    },
    '6524vkk5': {
      'en': 'Notice Period',
      'ar': 'فترة إشعار',
    },
    'w0ytwt8z': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'umrzbu6r': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '5oms4570': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'olv4iajz': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'ryn516kc': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '00g03de3': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
  },
  // bannerPackage
  {
    '5dhsykx1': {
      'en': 'Hello World ',
      'ar': '',
    },
    '4pvxdq6u': {
      'en': 'Hello World ',
      'ar': '',
    },
    'w5ujiqo9': {
      'en': 'Hello World ',
      'ar': '',
    },
  },
  // Miscellaneous
  {
    'll1319ys': {
      'en': 'TextField',
      'ar': '',
    },
    '23v5eqk4': {
      'en': 'To update profile picture.',
      'ar': 'لتحديث الصورة الشخصية.',
    },
    'p4ltqw1v': {
      'en': 'To upload user profile photo.',
      'ar': 'لتحميل صورة الملف الشخصي للمستخدم',
    },
    '8zttk6ad': {
      'en': 'To get updates.',
      'ar': '',
    },
    'ao0kvvzp': {
      'en': 'Please enter correct info to continue.',
      'ar': 'الرجاء إدخال المعلومات الصحيحة للمتابعة.',
    },
    '1lklg285': {
      'en': 'Password reset email sent!',
      'ar': 'تم إرسال البريد الإلكتروني لإعادة تعيين كلمة المرور!',
    },
    '076jfx7k': {
      'en': 'Email required!',
      'ar': 'البريد الإلكتروني مطلوب!',
    },
    'vw3gvgpx': {
      'en': 'Phone number required ',
      'ar': 'رقم الهاتف مطلوب',
    },
    '7akfld17': {
      'en': 'Passwords doesn\'t match',
      'ar': 'كلمات المرور غير متطابقة',
    },
    '5ucvucv5': {
      'en': 'Enter SMS verification code',
      'ar': 'أدخل رمز التحقق عبر الرسائل القصيرة',
    },
    'tje273rs': {
      'en':
          'Too long since most recent sign in. Sign in again before deleting your account.',
      'ar':
          'مر وقت طويل جدًا منذ آخر تسجيل دخول. قم بتسجيل الدخول مرة أخرى قبل حذف حسابك.',
    },
    'zwggcq3q': {
      'en':
          'Too long since most recent sign in. Sign in again before updating your email.',
      'ar':
          'مضى وقت طويل جدًا منذ آخر تسجيل دخول. قم بتسجيل الدخول مرة أخرى قبل تحديث بريدك الإلكتروني.',
    },
    'w0icwzvb': {
      'en': 'Email change confirmation email sent!',
      'ar': 'Email change confirmation email sent!',
    },
    'nrcvl4vp': {
      'en': 'Email already in use by another account',
      'ar': 'البريد الإلكتروني قيد الاستخدام بالفعل من قبل حساب آخر',
    },
    'j7bc853b': {
      'en': 'Incorrect login details or User does not exist.',
      'ar': 'تفاصيل تسجيل الدخول غير صحيحة أو المستخدم غير موجود.',
    },
    'rchnj4ey': {
      'en': 'Invalid file format',
      'ar': 'تنسيق الملف غير صالح',
    },
    'ch4m73cn': {
      'en': 'Uploading file...',
      'ar': 'جارٍ تحميل الملف...',
    },
    'es0qdnb5': {
      'en': 'Success! ',
      'ar': 'نجاح!',
    },
    '5rltk6x3': {
      'en': 'Failed to upload data',
      'ar': 'فشل تحميل البيانات',
    },
    '20lwrzlk': {
      'en': '',
      'ar': '',
    },
    '1oh947ky': {
      'en': '',
      'ar': '',
    },
    'h3386pj5': {
      'en': 'Gallery',
      'ar': 'معرض',
    },
    'b0ja2i7y': {
      'en': 'Gallery (Photo)',
      'ar': 'معرض (صور)',
    },
    'o2bl0nzf': {
      'en': '',
      'ar': '',
    },
    '2uxgdo8y': {
      'en': 'Camera',
      'ar': 'آلة تصوير',
    },
    'thtnoysj': {
      'en': '',
      'ar': '',
    },
    'ehe9tp51': {
      'en': '',
      'ar': '',
    },
    'a98epb27': {
      'en': '',
      'ar': '',
    },
    '3mb4jvub': {
      'en': '',
      'ar': '',
    },
  },
].reduce((a, b) => a..addAll(b));
