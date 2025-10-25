import 'package:balacona/core/config/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/overlay/show_modal_bottom_sheet.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';
import '../buttons/app_button.dart';

const String _routeName = "UnAuthenticatedBottomSheet";

class UnAuthenticatedBottomSheet extends StatelessWidget {
  const UnAuthenticatedBottomSheet._();

  static Future<void> show() async {
    if (AppRouter.getCurrentRoute == _routeName) {
      return;
    }

    await showAppModalBottomSheet(
      context: AppRouter.appContext,
      isDismissible: false,
      child: const UnAuthenticatedBottomSheet._(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // const AppSvgIcon(
          //   path: "assets/illustrations/guest_login_illustration.svg",
          // ),
          const SizedBox(height: 16),
          AuthenticationHeaderWidget(
            subHeader: appLocalizer.unAuthenticatedMessage,
            hasLogo: false,
            style: TextStyles.semiBold14,
          ),
          const SizedBox(height: 32),
          AppButton(
            text: appLocalizer.login,
            onPressed: () {
              if (routeObserver.isDeepLinked()) {
                AppRouter.pop();
                AppRouter.pushReplacementNamed(AppRoutes.home);
              } else {
                AppRouter.popUntil(
                  predicate: (route) => route.settings.name == AppRoutes.home,
                );
                AppAuthenticationBloc.of(context).add(LoggedOutEvent());
              }
            },
          ),
        ],
      ),
    );
  }
}
