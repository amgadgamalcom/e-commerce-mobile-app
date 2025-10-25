import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/cart/domain/entity/cart_entity.dart';
import 'package:balacona/src/cart/domain/use_cases/update_product_cart_use_case.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/cart/presentation/cart_cubit_states.dart';
import 'package:balacona/src/cart/presentation/cart_proceed_page.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CartPage extends StatefulWidget {
  static const routeName = "/cartPage";
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    context.read<CartCubit>().loadCartDataWithoutLoading();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.cart,
        ),
      ),
      body: BlocListener<CartCubit, CartCubitState>(
        listenWhen: (previous, current) =>
            previous.deleteProduct != current.deleteProduct,
        listener: (context, state) {
          if (state.deleteProduct.isFailure) {
            AppToasts.error(context,
                message: state.deleteProduct.failure!.message);
          } else if (state.deleteProduct.isSuccess) {
            AppToasts.success(context, message: state.deleteProduct.data!);
          }
        },
        child: BlocListener<CartCubit, CartCubitState>(
          listenWhen: (previous, current) =>
              previous.updateProduct != current.updateProduct,
          listener: (context, state) {
            if (state.updateProduct.isFailure) {
              AppToasts.error(
                context,
                message: state.updateProduct.failure!.message,
              );
            }
          },
          child: BlocBuilder<CartCubit, CartCubitState>(
            builder: (context, state) {
              if (state.getCartData.isLoading) {
                return const _CartBodyPage();
              }
              if (state.getCartData.isSuccess) {
                if (state.getCartData.data!.cartCount == 0) {
                  return const _EmptyCartBody();
                } else {
                  return _CartBodyPage(
                    item: state.getCartData.data!,
                  );
                }
              }
              if (state.getCartData.isFailure) {
                return AppFailWidget(
                  onRetry: () {
                    context.read<CartCubit>().loadCartData();
                  },
                );
              }
              return const SpinKitLoadingWidget();
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: BlocBuilder<CartCubit, CartCubitState>(
          builder: (context, state) {
            if (state.getCartData.isSuccess &&
                state.getCartData.data?.cartCount != 0) {
              return const _ActionMakingButton();
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}

class _EmptyCartBody extends StatelessWidget {
  const _EmptyCartBody();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppImage(
            height: 158,
            path: AppIllustrations.emptyCartIll,
          ),
          Text(
            appLocalizer.cartEmpty,
            style: TextStyles.medium20,
          ),
          const SizedBox(
            height: 16,
          ),
          AppButton(
            onPressed: () => AppRouter.popUntil(),
            text: appLocalizer.shopNow,
            padding: const EdgeInsets.symmetric(
              vertical: 11,
              horizontal: 45,
            ),
            isExpanded: false,
          ),
        ],
      ),
    );
  }
}

class _CartBodyPage extends StatelessWidget {
  final CartEntity? item;
  const _CartBodyPage({
    this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: item == null,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CardContainer(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.storeInfo,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        AppImage(
                          path: item?.data.first.systemStore.logo ??
                              ProviderDetailsEntity.example.logo,
                          width: 46,
                          height: 46,
                          radius: 8,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Flexible(
                          child: Text(
                            item?.data.first.systemStore.name ??
                                ProviderDetailsEntity.example.name,
                            style: TextStyles.semiBold14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CardContainer(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizer.products,
                      style: TextStyles.semiBold16,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    ...List.generate(
                      item?.data.length ?? 5,
                      (i) => _ProductCardTile(
                        model: item?.data[i] ?? CartItem.example,
                        isLast: i == (item?.data.length ?? 5) - 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CardContainer(
                child: Column(
                  children: [
                    // total products price section
                    _PriceTileSummery(
                      title: appLocalizer.totalProductsPrice,
                      price: "${item?.priceData.subtotalWithoutVat}",
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    // tax price section
                    _PriceTileSummery(
                      title:
                          "${appLocalizer.tax} (${item?.priceData.vatPercent}%)",
                      price: ((item?.priceData.subtotalWithoutVat ?? 0) *
                              (item?.priceData.vatPercent ?? 0) /
                              100)
                          .toStringAsFixed(2),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Divider(
                      color: AppColors.grey2Color,
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    _PriceTileSummery(
                      title: appLocalizer.totalPriceTaxIncluded,
                      price: "${item?.priceData.totalWithVat}",
                      priceColor: AppColors.secondary400,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductCardTile extends StatefulWidget {
  final bool isLast;
  final CartItem model;

  const _ProductCardTile({
    this.isLast = false,
    required this.model,
  });

  @override
  State<_ProductCardTile> createState() => _ProductCardTileState();
}

class _ProductCardTileState extends State<_ProductCardTile> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return BlocListener<CartCubit, CartCubitState>(
      listenWhen: (previous, current) =>
          current.deleteProduct.isLoading == false &&
          current.updateProduct.isLoading == false,
      listener: (context, state) {
        setState(() {
          isLoading = false;
        });
      },
      child: Skeletonizer(
        enabled: isLoading,
        child: Container(
          padding: EdgeInsets.only(
            bottom: widget.isLast ? 0 : 12,
          ),
          margin: const EdgeInsets.only(
            bottom: 8,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color:
                    widget.isLast ? Colors.transparent : AppColors.grey2Color,
              ),
            ),
          ),
          child: Row(
            children: [
              AppImage(
                path: widget.model.product.image,
                width: 62,
                height: 93,
                radius: 4,
              ),
              const SizedBox(
                width: 8,
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            widget.model.product.categoryName,
                            maxLines: 1,
                            style: TextStyles.regular12.copyWith(
                              color: AppColors.text4,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              color: AppColors.warning500,
                            ),
                            Text(
                              widget.model.product.rating.toString(),
                              style: TextStyles.regular12.copyWith(
                                color: AppColors.text4,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      widget.model.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.semiBold14,
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.center,
                      children: [
                        RiyalPriceText(
                          price: widget.model.product.discountPrice != null
                              ? widget.model.product.discountPrice!
                              : widget.model.product.price,
                          priceTextStyle: TextStyles.bold14.copyWith(
                            color: AppColors.secondary400,
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        if (widget.model.product.discountPrice != null)
                          RiyalPriceText(
                            price: widget.model.product.price,
                            priceTextStyle: TextStyles.regular12.copyWith(
                              color: AppColors.text4,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        // more or less quantity
                        IconButton(
                          constraints: const BoxConstraints(
                            minWidth: 22,
                            minHeight: 22,
                            maxWidth: 22,
                            maxHeight: 22,
                          ),
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              AppColors.primary,
                            ),
                          ),
                          onPressed: () {
                            context.read<CartCubit>().updateProduct(
                                  UpdateProductCartParams(
                                    cartItemID: widget.model.id,
                                    productID: widget.model.product.id,
                                    quantity: widget.model.quantity + 1,
                                  ),
                                );
                            setState(() {
                              isLoading = true;
                            });
                          },
                          icon: Icon(
                            Icons.add,
                            color: AppColors.textInverted,
                            size: 10,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                          ),
                          child: Text(
                            "${widget.model.quantity}",
                          ),
                        ),
                        IconButton(
                          constraints: const BoxConstraints(
                            minWidth: 22,
                            minHeight: 22,
                            maxWidth: 22,
                            maxHeight: 22,
                          ),
                          style: ButtonStyle(
                            side: WidgetStatePropertyAll(
                              BorderSide(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          onPressed: () {
                            if (widget.model.quantity != 1) {
                              context.read<CartCubit>().updateProduct(
                                    UpdateProductCartParams(
                                      cartItemID: widget.model.id,
                                      productID: widget.model.product.id,
                                      quantity: widget.model.quantity - 1,
                                    ),
                                  );
                              setState(() {
                                isLoading = true;
                              });
                            }
                          },
                          icon: Icon(
                            Icons.remove,
                            color: AppColors.primary,
                            size: 10,
                          ),
                        ),
                        const Spacer(),
                        // remove button
                        Bounce(
                          onTap: () {
                            context
                                .read<CartCubit>()
                                .deleteProduct(widget.model.id);
                            setState(() {
                              isLoading = true;
                            });
                          },
                          child: AppSvgIcon(
                            path: AppIcons.trushSquareIc,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PriceTileSummery extends StatelessWidget {
  final String title, price;
  final Color? priceColor;
  const _PriceTileSummery({
    required this.title,
    required this.price,
    this.priceColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
        ),
        RiyalPriceText(
          price: price,
          priceTextStyle: TextStyles.bold16.copyWith(
            color: priceColor ?? AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _ActionMakingButton extends StatelessWidget {
  const _ActionMakingButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            text: appLocalizer.proceedCart,
            onPressed: () {
              AppRouter.pushNamed(
                CartProceedPage.routeName,
                arguments: context.read<CartCubit>(),
              );
            },
            buttonColor: AppColors.primary,
            textStyle: TextStyles.semiBold16.copyWith(
              color: AppColors.textInverted,
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          AppButton(
            onPressed: () => AppRouter.popUntil(),
            text: appLocalizer.proceedShopping,
            buttonColor: AppColors.primary50,
            textStyle: TextStyles.semiBold16.copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
