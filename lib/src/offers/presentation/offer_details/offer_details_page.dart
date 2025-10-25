import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/offers/domain/entities/offer_details_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_cubit.dart';
import 'package:balacona/src/offers/presentation/offer_details/offer_details_cubit.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart' as intl;
import 'package:skeletonizer/skeletonizer.dart';

class OfferDetailsPage extends StatelessWidget {
  const OfferDetailsPage({
    super.key,
    required this.offerEntity,
  });
  static const routeName = "/OfferDetailsPage";
  final OffersEntity offerEntity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appLocalizer.offerDetails),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocProvider(
            create: (context) => OfferDetailsCubit()..getData(offerEntity.id),
            child: BlocBuilder<OfferDetailsCubit, Async<OfferDetailsEntity>>(
              builder: (ctx, state) {
                if (state.isFailure) {
                  return AppFailWidget(
                    onRetry: () {
                      ctx.read<OfferDetailsCubit>().getData(offerEntity.id);
                    },
                  );
                }
                if (state.isLoading) {
                  return _PageBody(
                    model: OfferDetailsEntity.example,
                    isLoading: state.isLoading,
                  );
                }
                return _PageBody(
                  isLoading: state.isLoading,
                  model: state.data!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _PageBody extends StatelessWidget {
  final OfferDetailsEntity model;
  final bool isLoading;
  const _PageBody({required this.model, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Card(
            model: model,
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            model.categoryName ?? "",
            style: TextStyles.regular10.copyWith(
              color: AppColors.text4,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            model.title ?? "",
            style: TextStyles.semiBold14,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            model.description ?? "",
            style: TextStyles.light14,
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: _SimpleContainer(
                  title: appLocalizer.offerStartDate,
                  value: intl.DateFormat('d MMMM y', getLocale.languageCode)
                      .format(model.startDate ?? DateTime.now()),
                ),
              ),
              Expanded(
                child: _SimpleContainer(
                  title: appLocalizer.offerEndDate,
                  value: intl.DateFormat('d MMMM y', getLocale.languageCode)
                      .format(model.endDate ?? DateTime.now()),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Bounce(
            onTap: () => LaunchUrlUtils.openGoogleMapsApp(
              latitude: model.latLng?.latitude ?? 0,
              longitude: model.latLng?.longitude ?? 0,
            ),
            child: _SimpleContainer(
              title: appLocalizer.location,
              value: model.address ?? "",
              valueTextStyle: TextStyles.regular14.copyWith(
                decoration: TextDecoration.underline,
                decorationColor: AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatefulWidget {
  final OfferDetailsEntity model;
  const _Card({
    required this.model,
  });

  @override
  State<_Card> createState() => _CardState();
}

class _CardState extends State<_Card> {
  late OfferDetailsEntity model;
  @override
  void initState() {
    model = widget.model;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OffersCardCubit(),
      child: BlocConsumer<OffersCardCubit, Async<String>>(
        listener: (context, state) {
          if (state.isSuccess) {
            AppToasts.success(context, message: state.data!);
          }
        },
        builder: (context, favState) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, t) {
              if (!didPop &&
                  !context.read<OfferDetailsCubit>().state.isLoading) {
                AppRouter.pop(
                  data: model.isFavorite,
                );
              }
            },
            child: Container(
              margin: const EdgeInsets.only(
                bottom: 16,
              ),
              height: 180,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: AppImage(
                      path: model.image ?? "",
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
                        IconButton(
                          style: const ButtonStyle(
                            fixedSize: WidgetStatePropertyAll(Size(28, 28)),
                            minimumSize: WidgetStatePropertyAll(Size(28, 28)),
                            backgroundColor:
                                WidgetStatePropertyAll(Colors.white),
                          ),
                          onPressed: () {
                            setState(() {
                              model = model.copyWith(
                                isFavorite: !model.isFavorite!,
                              );
                            });
                            context.read<OffersCardCubit>().toggleFavoriteOffer(
                                  model.id ?? 0,
                                );
                          },
                          icon: Icon(
                            model.isFavorite == true
                                ?  Icons.bookmark : Icons.bookmark_border,
                            size: 16,
                            color: AppColors.red800,
                          ),
                        ),
                        Bounce(
                          onTap: () {
                            AppRouter.push(
                              ProviderDetailsPage(
                                providerId: model.providerName?.id ?? 0,
                                displayBottomSheet: false,
                              ),
                            );
                          },
                          child: Container(
                            constraints: const BoxConstraints(
                              maxWidth: 200,
                            ),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    model.providerName?.name ?? "",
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
                                  child: Transform.rotate(
                                    angle: Directionality.of(context) ==
                                            TextDirection.ltr
                                        ? -0.8
                                        : 0.8,
                                    child: const Icon(
                                      Icons.arrow_forward,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SimpleContainer extends StatelessWidget {
  final String title, value;
  final TextStyle? valueTextStyle;
  const _SimpleContainer({
    required this.title,
    required this.value,
    this.valueTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 68,
      ),
      alignment: AlignmentDirectional.centerStart,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primary50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            title,
            style: TextStyles.semiBold12.copyWith(
              color: AppColors.text2,
            ),
          ),
          Text(
            value,
            style: valueTextStyle ?? TextStyles.semiBold14,
          ),
        ],
      ),
    );
  }
}
