part of '../all_offers/offers_page.dart';

class OfferCard extends StatefulWidget {
  final OffersEntity model;
  const OfferCard({
    super.key,
    required this.model,
  });

  @override
  State<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends State<OfferCard> {
  late OffersEntity model;
  @override
  void initState() {
    super.initState();
    model = widget.model;
  }

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final results = await AppRouter.pushNamed(
          OfferDetailsPage.routeName,
          arguments: model,
        );
        if (results != null) {
          setState(() {
            model = model.copyWith(
              isFavorite: results as bool,
            );
          });
        }
      },
      child: BlocProvider(
        create: (context) => OffersCardCubit(),
        child: Container(
          margin: const EdgeInsets.only(
            bottom: 16,
          ),
          height: 236,
          child: Stack(
            children: [
              Positioned.fill(
                child: AppImage(
                  path: model.image,
                  radius: 12,
                ),
              ),
              Positioned(
                left: 8,
                right: 8,
                top: 8,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BlocConsumer<OffersCardCubit, Async<String>>(
                      listener: (context, state) {
                        if (state.isSuccess) {
                          AppToasts.success(context, message: state.data!);
                        }
                      },
                      builder: (context, state) {
                        return IconButton(
                          style: const ButtonStyle(
                            fixedSize: WidgetStatePropertyAll(Size(28, 28)),
                            minimumSize: WidgetStatePropertyAll(Size(28, 28)),
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.white),
                          ),
                          onPressed: () {
                            setState(() {
                              model = model.copyWith(
                                isFavorite: !model.isFavorite,
                              );
                            });
                            context
                                .read<OffersCardCubit>()
                                .toggleFavoriteOffer(model.id);
                          },
                          icon: Icon(
                            model.isFavorite
                                ?  Icons.bookmark : Icons.bookmark_border,
                            size: 16,
                            color: AppColors.red800,
                          ),
                        );
                      },
                    ),
                    Bounce(
                      onTap: () {
                        AppRouter.push(
                          ProviderDetailsPage(
                            providerId: model.provider.id,
                            displayBottomSheet: false,
                          ),
                        );
                      },
                      child: Container(
                        constraints: const BoxConstraints(
                          maxWidth: 200,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                model.provider.name,
                                style: TextStyles.semiBold12.copyWith(
                                  color: AppColors.primary,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(
                              width: 3.5,
                            ),
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: const Icon(
                                Icons.arrow_forward,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 8,
                right: 8,
                bottom: 8,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        model.categoryName,
                        style: TextStyles.regular14.copyWith(
                          color: AppColors.text4,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        model.name,
                        maxLines: 2,
                        style: TextStyles.semiBold14
                            .copyWith(overflow: TextOverflow.ellipsis),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Row(
                        children: [
                          Icon(
                            Iconsax.location,
                            color: AppColors.primary,
                            size: 16,
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Flexible(
                            child: Text(
                              model.location,
                              maxLines: 2,
                              style: TextStyles.regular12.copyWith(
                                color: AppColors.text2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
