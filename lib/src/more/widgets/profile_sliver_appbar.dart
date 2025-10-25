part of '../more_page.dart';

class _ProfileSliverAppbar extends StatelessWidget {
  const _ProfileSliverAppbar();

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      collapsedHeight: 100,
      expandedHeight: 144,
      pinned: true,
      flexibleSpace: SafeArea(
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(12),
            ),
            image: DecorationImage(
              image: AssetImage(AppImages.appbarBackground),
              fit: BoxFit.cover,
            ),
          ),
          child: FlexibleSpaceBar(
            expandedTitleScale: 1,
            titlePadding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LoggedUserCheckerWidget(
                  guestWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: appLocalizer.welcomeYou,
                              style: TextStyles.regular16.copyWith(
                                color: AppColors.textInverted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: appLocalizer.loginNow,
                              style: TextStyles.regular16.copyWith(
                                color: AppColors.textInverted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  loggedBuilder: (user) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        user.name,
                        style: TextStyles.medium16.copyWith(
                          color: AppColors.textInverted,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${user.mobile.code} ${user.mobile.phone}",
                        textDirection: TextDirection.ltr,
                        style: TextStyles.medium14.copyWith(
                          color: AppColors.textInverted,
                        ),
                      ),
                    ],
                  ),
                ),
                LoggedUserCheckerWidget(
                  guestWidget: AppButton(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    isExpanded: false,
                    buttonColor: const Color.fromARGB(50, 253, 253, 253),
                    onPressed: () {
                      AppRouter.popUntil();
                      AppAuthenticationBloc.of(context).add(LoggedOutEvent());
                    },
                    text: appLocalizer.login,
                    textStyle: TextStyles.medium14,
                  ),
                  loggedBuilder: (_) => AppButton(
                    isExpanded: false,
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 12,
                    ),
                    buttonColor: const Color.fromARGB(50, 253, 253, 253),
                    onPressed: () =>
                        AppRouter.pushNamed(EditNamePage.routeName),
                    text: appLocalizer.edit,
                    textStyle: TextStyles.medium14,
                    leading: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        end: 4,
                      ),
                      child: Icon(
                        Iconsax.user_edit_copy,
                        color: AppColors.textInverted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
