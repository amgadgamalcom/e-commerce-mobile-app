import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/utils/permissions/permissions_handler.dart';
import 'package:balacona/core/utils/share_and_url_launch/popular_sites/popular_sites_utils.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/auth_states/logged_user_checker_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/change_language/change_language_bottom_sheet.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/presentation/delete_account/delete_account_bottom_sheet.dart';
import 'package:balacona/src/authentication/presentation/logout/logout_bottom_sheet.dart';
import 'package:balacona/src/common/presentation/menu/contact_us/contact_us_cubit.dart';
import 'package:balacona/src/common/presentation/rate/rate_dialog.dart';
import 'package:balacona/src/favorites/presentation/favorites_page.dart';
import 'package:balacona/src/more/about_us/about_us_page.dart';
import 'package:balacona/src/more/edit_profile/edit_name/edit_name_page.dart';
import 'package:balacona/src/more/edit_profile/edit_phone/edit_phone_page.dart';
import 'package:balacona/src/more/widgets/tile_card.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_page.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/subscription_info/presentation/subscription_info_page.dart';
import 'package:bounce/bounce.dart';
import 'package:dartz/dartz.dart' hide State;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
part 'widgets/profile_sliver_appbar.dart';
part 'widgets/share_bottom_sheet.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const _ProfileSliverAppbar(),
          TileCard(
            items: [
              TileModel(
                title: appLocalizer.changePhoneNumber,
                icon: const Right(Iconsax.call),
                onTap: () => guestHandler(
                  () => AppRouter.pushNamed(EditPhonePage.routeName),
                  context,
                ),
              ),
              TileModel(
                title: appLocalizer.myOrders,
                icon: const Right(Iconsax.document_text),
                onTap: () => guestHandler(
                  () => AppRouter.pushNamed(AllOrdersPage.routeName),
                  context,
                ),
              ),
              TileModel(
                title: appLocalizer.mySubscription,
                icon: Left(AppIcons.subscriptionIc),
                onTap: () => guestHandler(
                  () => AppRouter.pushNamed(SubscriptionInfoPage.routeName),
                  context,
                ),
              ),
              TileModel(
                title: appLocalizer.favorite,
                icon: const Right(Icons.bookmark),
                onTap: () => guestHandler(
                  () => AppRouter.pushNamed(FavoritesPage.routeName),
                  context,
                ),
              ),
            ],
          ),
          TileCard(
            items: [
              TileModel(
                title: appLocalizer.contactUs,
                icon: const Right(Iconsax.sms_tracking),
                onTap: () => AppRouter.pushNamed(AppRoutes.contactPage),
              ),
              TileModel(
                title: appLocalizer.aboutApp,
                icon: const Right(Iconsax.warning_2),
                onTap: () => AppRouter.pushNamed(AboutUsPage.routeName),
              ),
              TileModel(
                title: appLocalizer.shareApp,
                icon: const Right(Icons.share),
                onTap: () => ShareBottomSheet.show(context),
              ),
              TileModel(
                title: appLocalizer.rateApp,
                icon: const Right(Iconsax.star_1),
                onTap: () => guestHandler(
                  () => RateDialog.show(context),
                  context,
                ),
              ),
            ],
          ),
          TileCard(
            items: [
              TileModel(
                title: appLocalizer.notificationSettings,
                icon: const Right(Iconsax.notification),
                trailing: const NotificationSwitch(),
                onTap: null,
              ),
              TileModel(
                title: appLocalizer.languageSettings,
                icon: Left(AppIcons.languageIc),
                onTap: () =>
                    ChangeLanguageBottomSheet.showAsDialog(context, true),
              ),
              if (!AppAuthenticationBloc.of(context).isGuest)
                TileModel(
                  title: appLocalizer.logOut,
                  icon: const Right(Iconsax.logout_1),
                  color: AppColors.error,
                  onTap: () => LogoutBottomSheet.show(context),
                ),
              if (!AppAuthenticationBloc.of(context).isGuest)
                TileModel(
                  title: appLocalizer.deleteAccount,
                  icon: const Right(Iconsax.profile_delete),
                  color: AppColors.error,
                  onTap: () => DeleteAccountBottomSheet.show(context),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void guestHandler(Function() task, BuildContext context) {
    if (!AppAuthenticationBloc.of(context).isGuest) {
      task();
    } else {
      GuestBottomSheet.show(context);
    }
  }
}

extension OppositeDirectionality on BuildContext {
  TextDirection get oppositeDirectionality {
    final current = Directionality.of(this);
    return current == TextDirection.ltr ? TextDirection.rtl : TextDirection.ltr;
  }
}

class NotificationSwitch extends StatefulWidget {
  const NotificationSwitch({super.key});

  @override
  State<NotificationSwitch> createState() => _NotificationSwitchState();
}

class _NotificationSwitchState extends State<NotificationSwitch>
    with WidgetsBindingObserver {
  bool notificationSettingsEnabled = true;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _checkNotificationPermission();
  }

  Future<void> _checkNotificationPermission() async {
    final isGranted = await PermissionsHandler.checkNotificationsPermission();
    if (mounted) {
      setState(() {
        notificationSettingsEnabled = isGranted;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkNotificationPermission();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.oppositeDirectionality,
      child: Transform.scale(
        alignment: AlignmentDirectional.centerStart,
        scale: 0.53,
        child: CupertinoSwitch(
          activeTrackColor: AppColors.primary,
          value: notificationSettingsEnabled,
          onChanged: (newVal) {
            PermissionsHandler.openSettings();
            // setState(() {
            //   notificationSettingsEnabled = newVal;
            // });
          },
        ),
      ),
    );
  }
}
