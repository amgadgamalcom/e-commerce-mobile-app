import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';

import 'package:balacona/material/overlay/show_modal_bottom_sheet.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';

class CompleteRegisterSuccessBottomSheet extends StatelessWidget {
  const CompleteRegisterSuccessBottomSheet._();

  static void show(BuildContext context) async => await showAppTopModalSheet(
        context: context,
        child: const CompleteRegisterSuccessBottomSheet._(),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      
        const SizedBox(height: 24),
        AuthenticationHeaderWidget(
          hasLogo: false,
          subHeader: appLocalizer.sendJoinRequestSuccessMessage,
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
