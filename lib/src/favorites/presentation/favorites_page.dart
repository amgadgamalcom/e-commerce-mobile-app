import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/events/presentation/all_events/events_cubit.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_page.dart';
import 'package:balacona/src/events/presentation/widgets/event_card_cubit.dart';
import 'package:balacona/src/favorites/domain/entities/favorite_tile_entity.dart';
import 'package:balacona/src/favorites/presentation/favorites_cubit.dart';
import 'package:balacona/src/favorites/presentation/favorites_state.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:balacona/src/offers/presentation/all_offers/offers_cubit.dart';
import 'package:balacona/src/offers/presentation/offer_details/offer_details_page.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card_cubit.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card_state.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_page.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FavoritesPage extends StatefulWidget {
  static const routeName = "/FavoritesPage";
  const FavoritesPage({super.key});
  static final views = [
    FavoriteTileEntity(
      title: appLocalizer.products,
      view: const _ProductsFragment(),
    ),
    FavoriteTileEntity(
      title: appLocalizer.providers,
      view: const _ProvidersFragment(),
    ),
    FavoriteTileEntity(
      title: appLocalizer.events,
      view: const _EventsFragment(),
    ),
    FavoriteTileEntity(
      title: appLocalizer.offers,
      view: const _OffersFragment(),
    ),
  ];

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.favorite,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 20,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: 20,
                  ),
                  ...List.generate(
                    FavoritesPage.views.length,
                    (i) => _TabTitle(
                      currentIndex: index,
                      tabId: i,
                      onTap: () => setState(() {
                        index = i;
                      }),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocProvider(
              create: (context) => FavoritesCubit()..loadAll(),
              child: IndexedStack(
                index: index,
                children: FavoritesPage.views.map((e) => e.view).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabTitle extends StatelessWidget {
  final int currentIndex;
  final int tabId;
  final void Function() onTap;
  const _TabTitle({
    required this.currentIndex,
    required this.tabId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: onTap,
      child: AnimatedContainer(
        padding: const EdgeInsets.symmetric(
          vertical: 13.5,
          horizontal: 12,
        ),
        duration: const Duration(milliseconds: 350),
        decoration: BoxDecoration(
          color:
              currentIndex == tabId ? AppColors.primary : AppColors.primary50,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          FavoritesPage.views[tabId].title,
          style: TextStyles.regular14.copyWith(
            color: currentIndex == tabId ? Colors.white : AppColors.text2,
          ),
        ),
      ),
    );
  }
}

class _ProductsFragment extends StatelessWidget {
  const _ProductsFragment();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      buildWhen: (previous, current) =>
          previous.favoriteProducts != current.favoriteProducts,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () =>
              context.read<FavoritesCubit>().loadFavoriteProducts(),
          child: CustomScrollView(
            slivers: [
              _GridViewBuilder<ShopNowProductEntity>(
                physics: const NeverScrollableScrollPhysics(),
                onFailureRetry: () =>
                    context.read<FavoritesCubit>().loadFavoriteProducts(),
                state: state.favoriteProducts,
                emptyWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      path: AppIcons.emptyFavorites,
                      height: 176,
                    ),
                    Text(
                      appLocalizer.emptyFavorites,
                      style: TextStyles.medium20,
                    ),
                  ],
                ),
                itemBuilder: (context, item) => _ProductCard(
                  item: item,
                ),
                loadingWidget: SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return Skeletonizer(
                          child: _ProductCard(
                            item: ShopNowProductEntity.example,
                          ),
                        );
                      },
                      childCount: 4,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 231,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                    ),
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 231,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProvidersFragment extends StatelessWidget {
  const _ProvidersFragment();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      buildWhen: (previous, current) =>
          previous.favoriteProviders != current.favoriteProviders,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () =>
              context.read<FavoritesCubit>().loadFavoriteProviders(),
          child: CustomScrollView(
            slivers: [
              _ListViewBuilder<ProviderEntity>(
                state: state.favoriteProviders,
                onFailureRetry: () =>
                    context.read<FavoritesCubit>().loadFavoriteProviders(),
                emptyWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      path: AppIcons.emptyFavorites,
                      height: 176,
                    ),
                    Text(
                      appLocalizer.emptyFavorites,
                      style: TextStyles.medium20,
                    ),
                  ],
                ),
                loadingWidget: Skeletonizer(
                  child: _ProviderCard(providerModel: ProviderEntity.example),
                ),
                itemBuilder: (context, item) =>
                    _ProviderCard(providerModel: item),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EventsFragment extends StatelessWidget {
  const _EventsFragment();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      buildWhen: (previous, current) =>
          previous.favoriteEvents != current.favoriteEvents,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () => context.read<FavoritesCubit>().loadFavoriteEvents(),
          child: CustomScrollView(
            slivers: [
              _ListViewBuilder<EventsEntity>(
                padding: const EdgeInsets.all(20),
                state: state.favoriteEvents,
                onFailureRetry: () =>
                    context.read<FavoritesCubit>().loadFavoriteEvents(),
                emptyWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      path: AppIcons.emptyFavorites,
                      height: 176,
                    ),
                    Text(
                      appLocalizer.emptyFavorites,
                      style: TextStyles.medium20,
                    ),
                  ],
                ),
                loadingWidget: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Skeletonizer(
                    child: _EventCard(model: EventsEntity.example),
                  ),
                ),
                itemBuilder: (context, item) => _EventCard(model: item),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OffersFragment extends StatelessWidget {
  const _OffersFragment();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      buildWhen: (previous, current) =>
          previous.favoriteOffers != current.favoriteOffers,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () => context.read<FavoritesCubit>().loadFavoriteOffers(),
          child: CustomScrollView(
            slivers: [
              _ListViewBuilder<OffersEntity>(
                padding: const EdgeInsets.all(20),
                onFailureRetry: () =>
                    context.read<FavoritesCubit>().loadFavoriteOffers(),
                state: state.favoriteOffers,
                emptyWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppSvgIcon(
                      path: AppIcons.emptyFavorites,
                      height: 176,
                    ),
                    Text(
                      appLocalizer.emptyFavorites,
                      style: TextStyles.medium20,
                    ),
                  ],
                ),
                loadingWidget: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Skeletonizer(
                    child: _OfferCard(model: OffersEntity.example),
                  ),
                ),
                itemBuilder: (context, item) => _OfferCard(model: item),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GridViewBuilder<T> extends StatelessWidget {
  final Async<List<T>> state;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final SliverGridDelegate gridDelegate;
  final ScrollController? controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final Widget? loadingWidget;
  final void Function()? onFailureRetry;
  final Widget? emptyWidget;

  const _GridViewBuilder({
    super.key,
    required this.state,
    required this.itemBuilder,
    required this.gridDelegate,
    this.emptyWidget,
    this.onFailureRetry,
    this.controller,
    this.physics,
    this.padding,
    this.loadingWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (state.isSuccess && state.data != null && state.data!.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: emptyWidget ??
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppImage(
                      path: AppImages.emptyStateProducts,
                      height: 180,
                    ),
                    Text(appLocalizer.noData),
                  ],
                ),
          ),
        ),
      );
    }
    if (state.isLoading) {
      if (loadingWidget != null) {
        return loadingWidget!;
      } else {
        return const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: SpinKitLoadingWidget()),
          ),
        );
      }
    }

    if (state.isFailure) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: AppFailWidget(
            onRetry: onFailureRetry,
          ),
        ),
      );
    }

    return SliverPadding(
      padding: padding ?? EdgeInsets.zero,
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return itemBuilder(context, state.data![index]);
          },
          childCount: state.data?.length,
        ),
        gridDelegate: gridDelegate,
      ),
    );
  }
}

class _ListViewBuilder<T> extends StatelessWidget {
  final Async<List<T>> state;
  final Widget Function(BuildContext context, T item) itemBuilder;

  final ScrollController? controller;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;
  final Widget? loadingWidget;
  final Widget? emptyWidget;
  final Widget? failureWidget;
  final void Function()? onFailureRetry;

  const _ListViewBuilder({
    super.key,
    required this.state,
    required this.itemBuilder,
    this.controller,
    this.physics,
    this.padding,
    this.loadingWidget,
    this.emptyWidget,
    this.failureWidget,
    this.onFailureRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (state.isLoading) {
          if (loadingWidget != null) {
            return SliverToBoxAdapter(child: loadingWidget!);
          } else {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: SpinKitLoadingWidget()),
              ),
            );
          }
        }

        if (state.isFailure) {
          if (failureWidget != null) {
            return SliverFillRemaining(
              child: failureWidget,
            );
          } else {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: AppFailWidget(
                  onRetry: onFailureRetry,
                ),
              ),
            );
          }
        }

        final items = state.data;
        if (items?.isEmpty == true) {
          return SliverFillRemaining(
            child: emptyWidget ?? Text(appLocalizer.noData),
          );
        }
        return SliverPadding(
          padding: padding ?? EdgeInsets.zero,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return itemBuilder(context, items[index]);
              },
              childCount: items!.length,
            ),
          ),
        );
      },
    );
  }
}

class _ProviderCard extends StatelessWidget {
  final ProviderEntity providerModel;
  const _ProviderCard({
    required this.providerModel,
  });
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final results = await AppRouter.push(
          ProviderDetailsPage(
            providerId: providerModel.id,
          ),
        );
        if (results != null && results == false && context.mounted) {
          context.read<FavoritesCubit>().deleteProvider(
                providerModel,
              );
        }
      },
      child: Container(
        height: 240,
        margin: const EdgeInsets.all(20).copyWith(
          bottom: 16,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AppImage(
                  path: providerModel.image,
                ),
              ),
            ),
            Positioned.directional(
              top: 8,
              end: 8,
              textDirection: Directionality.of(context),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  providerModel.featuredTag,
                  style: TextStyles.medium14.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            Positioned.directional(
              textDirection: Directionality.of(context),
              start: 8,
              end: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        providerModel.name,
                        style: TextStyles.medium16
                            .copyWith(overflow: TextOverflow.ellipsis),
                        maxLines: 2,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rate_rounded,
                          color: AppColors.warning500,
                        ),
                        const SizedBox(
                          width: 3,
                        ),
                        Text(
                          providerModel.rate.toString(),
                          style: TextStyles.medium14,
                        ),
                        const SizedBox(
                          width: 2,
                        ),
                        Text(
                          "(${providerModel.reviews.toInt()} ${appLocalizer.rate})",
                          style: TextStyles.regular14.copyWith(
                            color: AppColors.primary900,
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
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.item,
  });
  final ShopNowProductEntity item;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCardCubit(item.id),
      child: BlocBuilder<ProductCardCubit, ProductCardState>(
        builder: (context, state) {
          return Skeletonizer(
            enabled: state.toggleFavorite.isLoading,
            child: Bounce(
              onTap: () async {
                final results = await AppRouter.pushNamed(
                  ProductDetailsPage.routeName,
                  arguments: item.id,
                );
                if (results != null && results.runtimeType == bool) {
                  if (context.mounted && results == false) {
                    context.read<FavoritesCubit>().deleteProduct(item);
                    context.read<HomeCubit>().getHomeData();
                  }
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.textInverted,
                  border: Border.all(
                    color: AppColors.grey2Color,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: MultiBlocListener(
                  listeners: [
                    BlocListener<ProductCardCubit, ProductCardState>(
                      listenWhen: (previous, current) =>
                          previous.toggleFavorite != current.toggleFavorite,
                      listener: (context, state) {
                        // toggle favorite section
                        if (state.toggleFavorite.isFailure) {
                          AppToasts.error(context,
                              message: state.toggleFavorite.failure!.message);
                        } else if (state.toggleFavorite.isSuccess) {
                          context.read<HomeCubit>().getHomeData();
                          context.read<FavoritesCubit>().deleteProduct(item);
                          AppToasts.success(context,
                              message: state.toggleFavorite.data!);
                        }
                      },
                    ),
                    BlocListener<ProductCardCubit, ProductCardState>(
                      listenWhen: (previous, current) =>
                          previous.addToCart != current.addToCart,
                      listener: (context, state) {
                        // add to cart
                        if (state.addToCart.isFailure) {
                          AppToasts.error(
                            context,
                            message: state.addToCart.failure!.message,
                          );
                        } else if (state.addToCart.isSuccess) {
                          AppToasts.success(context,
                              message: state.addToCart.data!);
                          context.read<CartCubit>().loadCartData();
                        }
                      },
                    ),
                  ],
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // card
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: AppImage(
                              path: item.image,
                              height: 125,
                              width: 160,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0).copyWith(
                                bottom: 12,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          item.categoryName,
                                          maxLines: 1,
                                          style: TextStyles.regular12.copyWith(
                                            color: AppColors.text2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                      _RatingWidget(
                                        rating: item.rating,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    item.name,
                                    style: TextStyles.semiBold14,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            RiyalPriceText(
                                              price: item.discountPrice ??
                                                  item.price,
                                              priceTextStyle: TextStyles
                                                  .semiBold17
                                                  .copyWith(
                                                color: AppColors.secondary400,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 4,
                                            ),
                                            if (item.discountPrice != null)
                                              Flexible(
                                                child: RiyalPriceText(
                                                  price: item.price,
                                                  priceTextStyle: TextStyles
                                                      .regular12
                                                      .copyWith(
                                                    color: AppColors.greyColor,
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  currencyTextStyle: TextStyles
                                                      .regular12
                                                      .copyWith(
                                                    color: AppColors.greyColor,
                                                    decoration:
                                                        TextDecoration.none,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 32,
                                        height: 32,
                                        child: state.addToCart.isLoading
                                            ? const SpinKitLoadingWidget()
                                            : IconButton(
                                                style: ButtonStyle(
                                                  backgroundColor:
                                                      WidgetStatePropertyAll(
                                                          AppColors.primary),
                                                ),
                                                onPressed: () async {
                                                  await context
                                                      .read<ProductCardCubit>()
                                                      .addToCart(1);
                                                },
                                                icon: AppSvgIcon(
                                                  path: AppIcons.addToCartIc,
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
                      // fav and share buttons
                      Positioned(
                        top: 0,
                        right: 0,
                        left: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 28,
                                height: 28,
                                child: IconButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                        AppColors.textInverted),
                                  ),
                                  onPressed: () {
                                    context
                                        .read<ProductCardCubit>()
                                        .toggleFavorite();
                                  },
                                  icon: Icon(
                                    item.favorite
                                    ? Icons.bookmark : Icons.bookmark_border,
                                    color: AppColors.red800,
                                    size: 16,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 28,
                                height: 28,
                                child: IconButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                        AppColors.textInverted),
                                  ),
                                  onPressed: () {
                                    onShareUrl(item.shareUrl);
                                  },
                                  icon: AppSvgIcon(
                                    path: AppIcons.shareIc,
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
              ),
            ),
          );
        },
      ),
    );
  }

  void onShareUrl(String url) {
    // implement share url
    ShareUtils.shareUri(
      url,
    );
  }
}

class _RatingWidget extends StatelessWidget {
  const _RatingWidget({required this.rating});
  final num rating;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSvgIcon(
          path: AppIcons.ratingIc,
          size: 16,
        ),
        const SizedBox(
          width: 4,
        ),
        Text(
          "$rating",
          style: TextStyles.regular14,
        ),
      ],
    );
  }
}

class _EventCard extends StatelessWidget {
  final EventsEntity model;
  const _EventCard({
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EventCardCubit(),
      child: BlocConsumer<EventCardCubit, Async<String>>(
        listener: (ctx, state) {
          if (state.isSuccess) {
            context.read<FavoritesCubit>().deleteEvent(model);
            context.read<EventsCubit>().loadInitial();
            AppToasts.success(context,
                message: state.data ?? appLocalizer.doneSuccessfully);
          }
          if (state.isFailure) {
            AppToasts.error(context,
                message:
                    state.failure?.message ?? appLocalizer.unexpectedError);
          }
        },
        builder: (ctx, state) {
          return Skeletonizer(
            enabled: state.isLoading,
            child: Bounce(
              onTap: () async {
                final result = await AppRouter.pushNamed(
                  EventDetailsPage.routeName,
                  arguments: model.id,
                ) as bool?;
                if (context.mounted && result != null && result == false) {
                  context.read<FavoritesCubit>().deleteEvent(
                        model,
                      );
                  context.read<EventsCubit>().loadInitial();
                }
              },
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
                          IconButton(
                            style: const ButtonStyle(
                              fixedSize: WidgetStatePropertyAll(Size(28, 28)),
                              minimumSize: WidgetStatePropertyAll(Size(28, 28)),
                              backgroundColor:
                                  WidgetStatePropertyAll(Colors.white),
                            ),
                            onPressed: () {
                              ctx
                                  .read<EventCardCubit>()
                                  .toggleFavorite(model.id);
                            },
                            icon: Icon(
                              model.isFavorite
                             ? Icons.bookmark : Icons.bookmark_border,
                              color: AppColors.red800,
                              size: 16,
                            ),
                          ),
                          Bounce(
                            onTap: () {
                              AppRouter.push(
                                ProviderDetailsPage(
                                  providerId: model.id,
                                  mode: ProviderDisplayMode.centerMode,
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
                                      model.sponsor.name,
                                      style: TextStyles.semiBold14.copyWith(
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
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    model.name,
                                    maxLines: 2,
                                    style: TextStyles.semiBold14.copyWith(
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text(
                                      model.rate.toString(),
                                      style: TextStyles.regular14,
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Row(
                              children: [
                                RiyalPriceText(
                                  price: model.price,
                                  priceTextStyle: TextStyles.bold16.copyWith(
                                    color: AppColors.secondary400,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  appLocalizer.bookEvent,
                                  style: TextStyles.bold14.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                SizedBox(
                                  width: 16,
                                  child: Icon(
                                    Icons.arrow_right,
                                    color: AppColors.primary,
                                    opticalSize: 28,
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
        },
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final OffersEntity model;
  const _OfferCard({
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OffersCardCubit(),
      child: BlocConsumer<OffersCardCubit, Async<String>>(
        listener: (context, state) {
          if (state.isSuccess) {
            context.read<FavoritesCubit>().deleteOffer(
                  model,
                );
            context.read<OffersDataCubit>().loadInitial();
            AppToasts.success(context, message: state.data!);
          }
        },
        builder: (context, state) {
          return Skeletonizer(
            enabled: state.isLoading,
            child: Bounce(
              onTap: () async {
                final results = await AppRouter.pushNamed(
                  OfferDetailsPage.routeName,
                  arguments: model,
                );
                if (results != null && context.mounted && results == false) {
                  context.read<FavoritesCubit>().deleteOffer(model);
                  context.read<OffersDataCubit>().loadInitial();
                }
              },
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
                          IconButton(
                            style: const ButtonStyle(
                              fixedSize: WidgetStatePropertyAll(Size(28, 28)),
                              minimumSize: WidgetStatePropertyAll(Size(28, 28)),
                              backgroundColor:
                                  WidgetStatePropertyAll(Colors.white),
                            ),
                            onPressed: () {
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
        },
      ),
    );
  }
}
