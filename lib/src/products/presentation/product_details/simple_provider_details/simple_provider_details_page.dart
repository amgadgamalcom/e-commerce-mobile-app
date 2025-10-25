part of '../product_details_page.dart';

class SimpleProviderDetailsPage extends StatelessWidget {
  final SystemStore providerEntity;
  final cubit = SimpleProviderDetailsCubit();
  SimpleProviderDetailsPage({
    super.key,
    required this.providerEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.providerDetails,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<SimpleProviderDetailsCubit, Async<SystemStore>>(
            bloc: cubit..getSystemProvider(),
            builder: (context, state) {
              final data = state.data ?? SystemStore.example;
              if (state.isFailure) {
                return AppFailWidget(
                  onRetry: () => cubit..getSystemProvider(),
                );
              }
              return Skeletonizer(
                enabled: state.data == null,
                child: Column(
                  children: [
                    CardContainer(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              AppImage(
                                path: "${data.logo}",
                                width: 40,
                                height: 40,
                                radius: 4,
                              ),
                              const SizedBox(
                                width: 12,
                              ),
                              Expanded(
                                child: Text(
                                  "${data.name}",
                                  style: TextStyles.semiBold18,
                                ),
                              ),
                              Icon(
                                Icons.star_rounded,
                                color: AppColors.warning500,
                                size: 14,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text(
                                "(${data.averageRate})",
                                textDirection: TextDirection.ltr,
                                style: TextStyles.regular14.copyWith(
                                  color: AppColors.text4,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          ExpandableText(
                            text: "${data.description}",
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    if ((data.contactUsEntity != null &&
                            data.contactUsEntity?.getSocialLinks.isNotEmpty ==
                                true) ||
                        data.contactUsEntity!.mobiles.isNotEmpty ||
                        data.contactUsEntity!.whatsapp.isNotEmpty)
                      _CardWidget(
                        title: appLocalizer.contactInformation,
                        children: [
                          if (data.contactUsEntity!.mobiles.isNotEmpty)
                            _TileWidget(
                              icon: AppIcons.callBorderIc,
                              hasSeperator: true,
                              children: data.contactUsEntity?.mobiles.map(
                                    (e) {
                                      return GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () =>
                                            LaunchUrlUtils.openPhoneNumber(e),
                                        child: Text(
                                          e,
                                          style: TextStyles.regular14,
                                        ),
                                      );
                                    },
                                  ).toList() ??
                                  [],
                            ),
                          if (data.contactUsEntity!.whatsapp.isNotEmpty)
                            const SizedBox(height: 16),
                          if (data.contactUsEntity!.whatsapp.isNotEmpty)
                            _TileWidget(
                              icon:
                                  const $AssetsPopularSitesIconsGen().whatsapp,
                              hasSeperator: true,
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => LaunchUrlUtils.openInWhatsApp(
                                      "${data.contactUsEntity?.whatsapp}"),
                                  child: Text(
                                    "${data.contactUsEntity?.whatsapp}",
                                    style: TextStyles.regular14,
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 16),
                          if (data.contactUsEntity != null)
                            _TileWidget(
                              centerchildren: true,
                              children: [
                                Wrap(
                                  spacing: 23,
                                  runSpacing: 23,
                                  children:
                                      data.contactUsEntity!.getSocialLinks.map(
                                    (url) {
                                      return PopularSitesLinksUtils(url)
                                          .builder(
                                        context,
                                        (url, launchFun, siteWidget) {
                                          return InkWell(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            onTap: launchFun,
                                            child: Container(
                                              height: 32,
                                              width: 32,
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: const Color(0xffF7F8FA),
                                                border: Border.all(
                                                  color: AppColors.borderColor,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: FittedBox(
                                                child: siteWidget,
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ).toList(),
                                )
                              ],
                            ),
                          const SizedBox(height: 4),
                        ],
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
