import 'package:balacona/core/core.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card_cubit.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card_state.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.item,
  });
  final ShopNowProductEntity item;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  ProductCardCubit? cubit;
  late ShopNowProductEntity model;
  @override
  void initState() {
    model = widget.item;
    cubit = ProductCardCubit(model.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final results = await AppRouter.pushNamed(
          ProductDetailsPage.routeName,
          arguments: model.id,
        );
        if (results != null && results.runtimeType == bool) {
          setState(() {
            model = model.copyWith(
              favorite: results as bool,
            );
          });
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
              bloc: cubit,
              listenWhen: (previous, current) =>
                  previous.toggleFavorite != current.toggleFavorite,
              listener: (context, state) {
                // toggle favorite section
                if (state.toggleFavorite.isFailure) {
                  AppToasts.error(context,
                      message: state.toggleFavorite.failure!.message);
                } else if (state.toggleFavorite.isSuccess) {
                  AppToasts.success(context,
                      message: state.toggleFavorite.data!);
                }
              },
            ),
            BlocListener<ProductCardCubit, ProductCardState>(
              bloc: cubit,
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
                  AppToasts.success(context, message: state.addToCart.data!);
                  context.read<CartCubit>().loadCartData();
                }
              },
            ),
          ],
          child: BlocBuilder<ProductCardCubit, ProductCardState>(
            bloc: cubit,
            builder: (context, state) {
              return Stack(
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
                          path: model.image,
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
                                      model.categoryName,
                                      maxLines: 1,
                                      style: TextStyles.regular12.copyWith(
                                        color: AppColors.text2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  _RatingWidget(
                                    rating: model.rating,
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              Text(
                                model.name,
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
                                          price: model.discountPrice ??
                                              model.price,
                                          priceTextStyle:
                                              TextStyles.semiBold17.copyWith(
                                            color: AppColors.secondary400,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 4,
                                        ),
                                        if (model.discountPrice != null)
                                          Flexible(
                                            child: RiyalPriceText(
                                              price: model.price,
                                              priceTextStyle:
                                                  TextStyles.regular12.copyWith(
                                                color: AppColors.greyColor,
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              currencyTextStyle:
                                                  TextStyles.regular12.copyWith(
                                                color: AppColors.greyColor,
                                                decoration: TextDecoration.none,
                                                overflow: TextOverflow.ellipsis,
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
                                              if (AppAuthenticationBloc.of(
                                                      context)
                                                  .isGuest) {
                                                GuestBottomSheet.show(context);
                                                return;
                                              }
                                              await cubit?.addToCart(1);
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
                                if (AppAuthenticationBloc.of(context).isGuest) {
                                  GuestBottomSheet.show(context);
                                  return;
                                }
                                cubit?.toggleFavorite();
                                setState(() {
                                  model = model.copyWith(
                                    favorite: !model.favorite,
                                  );
                                });
                              },
                              icon: Icon(
                                model.favorite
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
                                onShareUrl(model.shareUrl);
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
              );
            },
          ),
        ),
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
