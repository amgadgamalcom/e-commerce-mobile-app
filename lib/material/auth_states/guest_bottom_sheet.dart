import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';
import '../buttons/app_button.dart';

const String _routeName = "GuestDialog";

class GuestBottomSheet extends StatelessWidget {
  const GuestBottomSheet({super.key});

  static Future<void> show(BuildContext context) async {
    final currentRouteName = AppRouter.getCurrentRoute;
    if (_routeName == currentRouteName) return;
    return await showAppDialog<void>(
      context: context,
      child: const GuestBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          appLocalizer.login,
          style: TextStyles.semiBold16,
        ),
        AuthenticationHeaderWidget(
          subHeader: appLocalizer.guestMessage,
          hasLogo: false,
          style: TextStyles.regular14,
        ),
        AppButton(
          text: appLocalizer.login,
          onPressed: () {
            AppRouter.popUntil();
            AppAuthenticationBloc.of(context).add(LoggedOutEvent());
          },
        ),
      ],
    );
  }
}
