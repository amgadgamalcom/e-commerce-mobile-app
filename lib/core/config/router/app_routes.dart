import 'package:balacona/src/cart/presentation/cart_page.dart';
import 'package:balacona/src/cart/presentation/cart_payment_page.dart';
import 'package:balacona/src/cart/presentation/cart_proceed_page.dart';
import 'package:balacona/src/categories/categories_page.dart';
import 'package:balacona/src/events/presentation/event_cart/event_cart_page.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_page.dart';
import 'package:balacona/src/favorites/presentation/favorites_page.dart';
import 'package:balacona/src/offers/presentation/offer_details/offer_details_page.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_page.dart';
import 'package:balacona/src/orders/presentation/order_details/events/event_order_details_page.dart';
import 'package:balacona/src/orders/presentation/order_details/products/product_order_details_page.dart';
import 'package:balacona/src/products/presentation/all_products/all_products_page.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_page.dart';
import 'package:balacona/src/providers/presentation/all_providers/providers_page.dart';
import 'package:balacona/src/more/about_us/about_us_page.dart';
import 'package:balacona/src/more/edit_profile/edit_name/edit_name_page.dart';
import 'package:balacona/src/more/edit_profile/edit_phone/edit_phone_page.dart';
import 'package:balacona/src/subscription_info/presentation/subscription_info_page.dart';

class AppRoutes {
  const AppRoutes._();

  static const home = '/';
  static const mainPage = '/MainPage';
  /// Authentication
  ///
  static const completeRegister = '/CompleteRegisterPage';
  static const register = '/RegisterPage';
  static const login = '/LoginPage';
  static const otp = '/OtpScreen';
  static const studentOtp = '/StudentOtpPage';
  static const forgetPassword = '/ForgetPasswordPage';
  static const resetPassword = '/ResetPasswordPage';
  static const updatePasswordPage = '/UpdatePasswordPage';
  static const updatePhonePage = '/UpdatePhonePage';

  /// Static Pages
  ///
  static const staticPage = '/StaticPage';
  static const contactPage = '/ContactPage';
  static const faqsPage = '/FaqsPage';
  static const changeLanguage = '/ChangeLanguagePage';
  static const paymentWebView = '/PaymentWebViewPage';
  static const aboutUsPage = AboutUsPage.routeName;
  static const editNamePage = EditNamePage.routeName;
  static const changePhonePage = EditPhonePage.routeName;
  static const categoriesPage = CategoriesPage.routeName;
  static const providersPage = ProvidersPage.routeName;
  static const notificationsPage = "/notifications";
  static const allProductsPage = AllProductsPage.routeName;
  static const productDetailsPage = ProductDetailsPage.routeName;
  static const cartPage = CartPage.routeName;
  static const cartProceedPage = CartProceedPage.routeName;
  static const cartPaymentPage = CartPaymentPage.routeName;
  static const offersPackageDetails = OfferPackageDetails.routeName;
  static const offerDetails = OfferDetailsPage.routeName;
  static const eventDetailsPage = EventDetailsPage.routeName;
  static const eventCartPage = EventCartPage.routeName;
  static const allOrdersPage = AllOrdersPage.routeName;
  static const productOrderDetailsPage = ProductOrderDetailsPage.routeName;
  static const eventOrderDetailsPage = EventOrderDetailsPage.routeName;
  static const favoritesPage = FavoritesPage.routeName;
  static const subsciptionInfoPage = SubscriptionInfoPage.routeName;

  /// Student
  ///
  // static const studentAccountPage = '/StudentAccountPage';
  // static const studentAccountPersonalInfoPage =
  //     '/StudentAccountPersonalInfoPage';
  // static const studentAccountBankInfoPage = '/StudentAccountBankInfoPage';
  // static const studentAddChildPage = '/StudentAddChildPage';
  // static const studentSwitchAccountPage = '/StudentSwitchAccountPage';
  // static const studentStaticPage = '/StudentStaticPage';

  /// Teacher
  ///
  // static const teacherWallet = '/TeacherWalletPage';
  // static const teacherAccountPage = '/TeacherAccountPage';
  // static const teacherAccountPersonalInfoPage =
  //     "/TeacherAccountPersonalInfoPage";
  // static const teacherAccountBanknfoPage = "/TeacherAccountBankInfoPage";
  // static const teacherChangePhonePage = "/teacherChangePhonePage";
  // static const teacherChangePasswordPage = "/teacherChangePasswordPage";
  // static const teacherOtp = '/teacherOtpPage';
  // static const teacherStaticPage = '/TeacherStaticPage';
}
