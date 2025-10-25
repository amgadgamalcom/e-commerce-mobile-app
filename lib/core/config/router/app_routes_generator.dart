import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/cart/presentation/cart_page.dart';
import 'package:balacona/src/cart/presentation/cart_payment_page.dart';
import 'package:balacona/src/cart/presentation/cart_proceed_page.dart';
import 'package:balacona/src/common/domain/entity/menu/static_page_type_enum.dart';
import 'package:balacona/src/common/presentation/menu/contact_us/contact_us_page.dart';
import 'package:balacona/src/common/presentation/menu/static_page/static_page.dart';
import 'package:balacona/src/events/presentation/event_cart/event_cart_page.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_cubit.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_page.dart';
import 'package:balacona/src/favorites/presentation/favorites_page.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/categories/categories_page.dart';
import 'package:balacona/src/notifications/presentation/notifications_cubit.dart';
import 'package:balacona/src/notifications/presentation/notifications_dialog.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:balacona/src/offers/presentation/offer_details/offer_details_page.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details.dart';
import 'package:balacona/src/offers/presentation/offer_package_details/offer_package_details_cubit.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_page.dart';
import 'package:balacona/src/orders/presentation/order_details/events/event_order_details_page.dart';
import 'package:balacona/src/orders/presentation/order_details/products/product_order_details_page.dart';
import 'package:balacona/src/products/presentation/all_products/all_products_page.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_cubit.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_page.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:balacona/src/providers/presentation/all_providers/providers_cubit.dart';
import 'package:balacona/src/providers/presentation/all_providers/providers_page.dart';
import 'package:balacona/src/more/about_us/about_us_page.dart';
import 'package:balacona/src/more/edit_profile/edit_name/edit_name_page.dart';
import 'package:balacona/src/more/edit_profile/edit_phone/edit_phone_page.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:balacona/src/subscription_info/presentation/subscription_info_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/material/change_language/change_language_page.dart';
import 'package:balacona/src/authentication/presentation/forget_password/forget_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/forget_password/forget_password_page.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/authentication/presentation/reset_password/reset_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/reset_password/reset_password_page.dart';

import 'package:balacona/src/authentication/presentation/complete_reqister/complete_register_cubit.dart';
import 'package:balacona/src/authentication/presentation/complete_reqister/complete_register_page.dart';
import 'package:balacona/src/authentication/presentation/login/login_cubit.dart';
import 'package:balacona/src/authentication/presentation/register/register_tab.dart';
import 'package:balacona/src/authentication/presentation/update_password/update_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/update_password/update_password_page.dart';
import 'package:balacona/src/authentication/presentation/update_phone/update_phone_cubit.dart';
import 'package:balacona/src/authentication/presentation/update_phone/update_phone_page.dart';
import 'package:balacona/src/common/presentation/menu/faqs/faqs_page.dart';

import 'package:balacona/src/wallet/presentation/payment_web_view/payment_webview_page.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/my_app.dart';

import '../../../src/authentication/presentation/shared/main_auth_page.dart';

class AppRoutesGenerator {
  const AppRoutesGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final Widget page;
    switch (settings.name) {
      case AppRoutes.home:
        page = const BuilderScreen();

      /// Common and static and common pages
      ///
      case AppRoutes.contactPage:
        page = const ContactUsPage();
      case AppRoutes.changeLanguage:
        page = const ChangeLanguagePage();
      case AppRoutes.faqsPage:
        page = const FaqsPage();
      case AppRoutes.paymentWebView:
        final arguments = settings.arguments as PaymentWebViewPage;
        page = arguments;
      case AppRoutes.categoriesPage:
        final arguments = settings.arguments as List<MainCategoryEntity>;
        page = CategoriesPage(
          allItems: arguments,
        );
      case AppRoutes.allProductsPage:
        page = AllProductsPage();

      case AppRoutes.cartPage:
        page = const CartPage();

      case AppRoutes.offerDetails:
        final arguments = settings.arguments as OffersEntity;
        page = OfferDetailsPage(
          offerEntity: arguments,
        );
      case AppRoutes.eventDetailsPage:
        final arguments = settings.arguments as int;
        page = EventDetailsPage(
          id: arguments,
        );

      case AppRoutes.offersPackageDetails:
        page = BlocProvider(
          create: (context) => OfferPackageDetailsCubit()..loadData(),
          child: const OfferPackageDetails(),
        );
      case AppRoutes.cartProceedPage:
        final arguments = settings.arguments as CartCubit;
        page = CartProceedPage(
          cubit: arguments,
        );
      case AppRoutes.cartPaymentPage:
        final arguments = settings.arguments as CartCubit;
        page = CartPaymentPage(
          cubit: arguments,
        );

      case AppRoutes.productDetailsPage:
        final arguments = settings.arguments as int;
        page = BlocProvider(
          create: (context) =>
              ProductDetailsCubit()..getProductDetails(arguments),
          child: ProductDetailsPage(
            productID: arguments,
          ),
        );
      case AppRoutes.notificationsPage:
        final arguments = settings.arguments as NotificationsCubit;
        page = NotifiactionDialog(cubit: arguments);

      case AppRoutes.providersPage:
        final arguments = settings.arguments as MainCategoryEntity;
        page = BlocProvider(
          create: (context) => ProvidersCubit()
            ..getAllProviders(GetProvidersParams(categoryId: arguments.id)),
          child: ProvidersPage(
            mainCategory: arguments,
          ),
        );

      /// Authentication
      ///
      case AppRoutes.login:
        page = BlocProvider(
          create: (context) => LoginCubit(),
          child: const MainAuthPage(),
        );

      case AppRoutes.register:
        page = const RegisterTab();
      case ProviderDetailsPage.routeName:
        final arguments = settings.arguments as int;
        page = ProviderDetailsPage(
          providerId: arguments,
        );
      case AppRoutes.completeRegister:
        page = BlocProvider(
          create: (context) => CompleteRegisterCubit(),
          child: const CompleteRegisterPage(),
        );
      case AppRoutes.forgetPassword:
        final arguments = settings.arguments as ForgetPasswordPage;
        page = BlocProvider(
          create: (context) => ForgetPasswordCubit(),
          child: arguments,
        );
      case AppRoutes.otp:
        final arguments = settings.arguments as OtpPage;
        page = arguments;
      case AppRoutes.resetPassword:
        page = BlocProvider(
          create: (context) => ResetPasswordCubit(),
          child: const ResetPasswordPage(),
        );
      case AppRoutes.updatePhonePage:
        page = BlocProvider(
          create: (context) => UpdatePhoneCubit(),
          child: const StudentUpdatePhonePage(),
        );
      case AppRoutes.updatePasswordPage:
        page = BlocProvider(
          create: (context) => UpdatePasswordCubit(),
          child: const StudentUpdatePasswordPage(),
        );

      case AppRoutes.aboutUsPage:
        page = const AboutUsPage();
      case AppRoutes.editNamePage:
        page = const EditNamePage();
      case AppRoutes.changePhonePage:
        page = const EditPhonePage();
      case AppRoutes.eventCartPage:
        final args = settings.arguments as EventDetailsCubit;
        page = EventCartPage(
          cubit: args,
        );
      case AppRoutes.allOrdersPage:
        page = const AllOrdersPage();
      case AppRoutes.favoritesPage:
        page = const FavoritesPage();
      case AppRoutes.subsciptionInfoPage:
        page = const SubscriptionInfoPage();
      case AppRoutes.productOrderDetailsPage:
        final arguments = settings.arguments as int;
        page = ProductOrderDetailsPage(
          order: arguments,
        );
      case AppRoutes.eventOrderDetailsPage:
        final arguments = settings.arguments as EventOrderDetailsModel;
        page = EventOrderDetailsPage(
          order: arguments,
        );

      case AppRoutes.staticPage:
        final arguments = settings.arguments as StaticPageTypeEnum;
        page = StaticPage(
          pageType: arguments,
        );
      default:
        Widget? deepLinked;
        if (settings.name?.contains("share") == true) {
          if (settings.name?.contains("products") == true) {
            deepLinked = BlocProvider(
              create: (context) => ProductDetailsCubit()..getProductDetails(1),
              child: ProductDetailsPage(
                productID: extractIdFromUri(settings.name),
              ),
            );
          }
          if (settings.name?.contains("festivals") == true) {
            deepLinked = EventDetailsPage(
              id: extractIdFromUri(settings.name),
            );
          }
          if (settings.name?.contains("providers") == true) {
            deepLinked = ProviderDetailsPage(
              providerId: extractIdFromUri(settings.name),
            );
          }
        }
        page = deepLinked ??
            Scaffold(
              body: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${settings.name}",
                  ),
                  const Center(
                    child: SpinKitLoadingWidget(),
                  ),
                ],
              ),
            );
    }
    return MaterialPageRoute(
      builder: (context) => ResponsiveScaledBox(
        width: ResponsiveValue<double>(
          context,
          defaultValue: 450,
          conditionalValues: const [
            Condition.between(
                start: 0, end: 370, value: 355, landscapeValue: 500),
            Condition.between(
                start: 370, end: 450, value: 370, landscapeValue: 520),
            Condition.between(
                start: 450, end: 800, value: 440, landscapeValue: 780),
            Condition.between(
                start: 800, end: 1400, value: 540, landscapeValue: 820),
            Condition.between(
                start: 1400, end: 9999, value: 640, landscapeValue: 900),
          ],
        ).value,
        child: BouncingScrollWrapper.builder(
          context,
          page,
          dragWithMouse: true,
        ),
      ),
      settings: settings,
    );
  }

  static Route<dynamic> errorRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
            child: Text(
          '404 - Page not found okay ${settings.name}',
          style: TextStyles.regular20,
        )),
      ),
    );
  }
}

int extractIdFromUri(String? route) {
  final uri = Uri.parse(route ?? "");

  for (final segment in uri.pathSegments) {
    final id = int.tryParse(segment);
    if (id != null) return id;
  }
  return 0;
}
