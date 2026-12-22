import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(Locale('en'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('ar'),
  ];

  bool get isArabic => locale.languageCode == 'ar';

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Retail Store',
      'welcomeTitle': 'Welcome to our app',
      'welcomeSubtitle':
          'Shop online and get groceries delivered from stores to your home in as fast as 1 hour',
      'signUp': 'Sign Up',
      'signIn': 'Sign In',
      'signInPrompt': 'Enter your username or email and password to access your account',
      'signUpPrompt': 'Please enter your information to create an account.',
      'usernameOrEmail': 'Username or Email',
      'email': 'Email',
      'username': 'Username',
      'firstName': 'First Name',
      'lastName': 'Last Name',
      'password': 'Password',
      'confirmPassword': 'Confirm Password',
      'forgotPassword': 'Forgot Password?',
      'dontHaveAccount': "Don't have an account?",
      'demoCredentialsHint': 'Demo user: emilys / emilyspassword',
      'fillDemo': 'Use Demo',
      'shop': 'Shop',
      'explore': 'Explore',
      'cart': 'Cart',
      'orders': 'Orders',
      'account': 'Account',
      'categories': 'Categories',
      'popularDeals': 'Popular deals',
      'seeAll': 'see all',
      'search': 'Search',
      'searchHint': 'Search products...',
      'noResults': 'No products found',
      'retry': 'Retry',
      'addToCart': 'Add To cart',
      'addedToCart': 'Added to cart',
      'perUnit': '/st',
      'unitPriceLabel': '1kg.price',
      'checkOut': 'Check Out',
      'emptyCart': 'Your cart is empty',
      'total': 'Total',
      'orderPlaced': 'Order placed successfully!',
      'ongoing': 'Ongoing',
      'history': 'History',
      'noOngoingOrders': 'No ongoing orders',
      'noOrderHistory': 'No order history yet',
      'delivered': 'Delivered',
      'cancelled': 'Cancelled',
      'processing': 'Processing',
      'markDelivered': 'Mark Delivered',
      'cancelOrder': 'Cancel',
      'profile': 'Profile',
      'editProfile': 'Edit Profile',
      'changePassword': 'Change Password',
      'myCards': 'My Cards',
      'appSettings': 'App Settings',
      'notifications': 'Notifications',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'english': 'English',
      'arabic': 'العربية',
      'logout': 'Logout',
      'save': 'Save',
      'cancel': 'Cancel',
      'profileUpdated': 'Profile updated',
      'passwordUpdated': 'Password updated',
      'newPassword': 'New Password',
      'fieldRequired': 'This field is required',
      'invalidEmail': 'Please enter a valid email',
      'shortPassword': 'Password must be at least 6 characters',
      'passwordMismatch': 'Passwords do not match',
      'forgotPasswordMessage':
          'Use demo credentials (emilys / emilyspassword) or sign up for a new account.',
      'cardsPlaceholder': 'Saved cards management coming soon.',
    },
    'ar': {
      'appTitle': 'متجر التجزئة',
      'welcomeTitle': 'مرحباً بك في تطبيقنا',
      'welcomeSubtitle':
          'تسوق عبر الإنترنت واحصل على البقالة من المتاجر إلى منزلك في أسرع وقت خلال ساعة واحدة',
      'signUp': 'إنشاء حساب',
      'signIn': 'تسجيل الدخول',
      'signInPrompt': 'أدخل اسم المستخدم أو البريد الإلكتروني وكلمة المرور للوصول إلى حسابك',
      'signUpPrompt': 'يرجى إدخال بياناتك لإنشاء حساب جديد.',
      'usernameOrEmail': 'اسم المستخدم أو البريد الإلكتروني',
      'email': 'البريد الإلكتروني',
      'username': 'اسم المستخدم',
      'firstName': 'الاسم الأول',
      'lastName': 'اسم العائلة',
      'password': 'كلمة المرور',
      'confirmPassword': 'تأكيد كلمة المرور',
      'forgotPassword': 'نسيت كلمة المرور؟',
      'dontHaveAccount': 'ليس لديك حساب؟',
      'demoCredentialsHint': 'حساب تجريبي: emilys / emilyspassword',
      'fillDemo': 'استخدام التجريبي',
      'shop': 'تسوق',
      'explore': 'استكشف',
      'cart': 'السلة',
      'orders': 'الطلبات',
      'account': 'الحساب',
      'categories': 'الفئات',
      'popularDeals': 'عروض شائعة',
      'seeAll': 'عرض الكل',
      'search': 'بحث',
      'searchHint': 'ابحث عن المنتجات...',
      'noResults': 'لم يتم العثور على منتجات',
      'retry': 'إعادة المحاولة',
      'addToCart': 'أضف إلى السلة',
      'addedToCart': 'تمت الإضافة إلى السلة',
      'perUnit': '/قطعة',
      'unitPriceLabel': 'سعر الكيلو',
      'checkOut': 'إتمام الشراء',
      'emptyCart': 'سلة التسوق فارغة',
      'total': 'الإجمالي',
      'orderPlaced': 'تم تقديم الطلب بنجاح!',
      'ongoing': 'جارية',
      'history': 'السجل',
      'noOngoingOrders': 'لا توجد طلبات جارية',
      'noOrderHistory': 'لا يوجد سجل طلبات بعد',
      'delivered': 'تم التوصيل',
      'cancelled': 'ملغي',
      'processing': 'قيد التجهيز',
      'markDelivered': 'تم الاستلام',
      'cancelOrder': 'إلغاء',
      'profile': 'الملف الشخصي',
      'editProfile': 'تعديل الملف الشخصي',
      'changePassword': 'تغيير كلمة المرور',
      'myCards': 'بطاقاتي',
      'appSettings': 'إعدادات التطبيق',
      'notifications': 'الإشعارات',
      'darkMode': 'الوضع الداكن',
      'language': 'اللغة',
      'english': 'English',
      'arabic': 'العربية',
      'logout': 'تسجيل الخروج',
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'profileUpdated': 'تم تحديث الملف الشخصي',
      'passwordUpdated': 'تم تحديث كلمة المرور',
      'newPassword': 'كلمة المرور الجديدة',
      'fieldRequired': 'هذا الحقل مطلوب',
      'invalidEmail': 'يرجى إدخال بريد إلكتروني صحيح',
      'shortPassword': 'يجب أن تكون كلمة المرور 6 أحرف على الأقل',
      'passwordMismatch': 'كلمتا المرور غير متطابقتين',
      'forgotPasswordMessage':
          'استخدم الحساب التجريبي (emilys / emilyspassword) أو قم بإنشاء حساب جديد.',
      'cardsPlaceholder': 'إدارة البطاقات المحفوظة قريباً.',
    },
  };

  String tr(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']?[key] ??
        key;
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
