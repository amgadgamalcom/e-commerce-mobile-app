import 'dart:async';

import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/config/values/assets.gen.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/utils/share_and_url_launch/popular_sites/popular_sites_utils.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/auth_states/unauthenticated_bottom_sheet.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/material/widgets/show_more_text.dart';
import 'package:balacona/src/cart/presentation/cart_cubit.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/use_cases/add_to_card_use_case.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_cubit.dart';
import 'package:balacona/src/products/presentation/product_details/product_details_states.dart';
import 'package:balacona/src/products/presentation/product_details/simple_provider_details/simple_provider_details_cubit.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'simple_provider_details/simple_provider_details_page.dart';

class ProductDetailsPage extends StatefulWidget {
  static const routeName = "/products";
  final int productID;

  const ProductDetailsPage({
    super.key,
    required this.productID,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  @override
  void initState() {
    super.initState();
    _addUnAuthenticatedListener();
  }

  void _addUnAuthenticatedListener() {
    UnAuthenticatedInterceptor.instance.addListener(
      () {
        UnAuthenticatedBottomSheet.show();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<ProductDetailsCubit, ProductDetailsState>(
        listenWhen: (previous, current) =>
            previous.productFavorite != current.productFavorite,
        listener: (context, state) {
          // product favorite section
          if (state.productFavorite.isSuccess) {
            AppToasts.success(context, message: state.productFavorite.data!);
          } else if (state.productFavorite.isFailure) {
            AppToasts.error(context,
                message: state.productFavorite.failure!.message);
          }
        },
        child: BlocListener<ProductDetailsCubit, ProductDetailsState>(
          listenWhen: (previous, current) =>
              previous.addToCart != current.addToCart,
          listener: (context, state) {
            // add to cart section
            if (state.addToCart.isSuccess) {
              AppToasts.success(context, message: state.addToCart.data!);
              context.read<CartCubit>().loadCartData();
            } else if (state.addToCart.isFailure) {
              AppToasts.error(context,
                  message: state.addToCart.failure!.message);
            }
          },
          child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
            builder: (context, state) {
              bool isLoading = true;
              ProductDetailsEntity productDetailsEntity =
                  ProductDetailsEntity.example;
              if (state.productDetails.isSuccess) {
                isLoading = false;
                productDetailsEntity = state.productDetails.data!;
              } else if (state.productDetails.isFailure) {
                return AppFailWidget(
                  onRetry: () {
                    context
                        .read<ProductDetailsCubit>()
                        .getProductDetails(widget.productID);
                  },
                );
              }
              return PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, t) {
                  if (!didPop && !isLoading) {
                    if (AppRouter.isFirst(context)) {
                      AppRouter.pushReplacementNamed(AppRoutes.home);
                    } else {
                      AppRouter.pop(data: productDetailsEntity.isFavorite);
                    }
                  }
                },
                child: SafeArea(
                  child: Skeletonizer(
                    enabled: isLoading,
                    child: _PageBody(
                      productEntity: productDetailsEntity,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            bool isLoading = true;
            ProductDetailsEntity productDetailsEntity =
                ProductDetailsEntity.example;
            if (state.productDetails.isSuccess) {
              isLoading = false;
              productDetailsEntity = state.productDetails.data!;
            } else if (state.productDetails.isFailure) {
              return AppFailWidget(
                onRetry: () {
                  context
                      .read<ProductDetailsCubit>()
                      .getProductDetails(widget.productID);
                },
              );
            }
            return Skeletonizer(
              enabled: isLoading,
              child: _AddToCartWidget(
                productDetailsEntity: productDetailsEntity,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PageBody extends StatelessWidget {
  final ProductDetailsEntity productEntity;
  const _PageBody({
    required this.productEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          left: 0,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.29,
            child: _ImageCarousel(
              productDetailsEntity: productEntity,
            ),
          ),
        ),
        DraggableScrollableSheet(
          builder: (ctx, controller) => _FullBodyPage(
            productEntity: productEntity,
            scrollController: controller,
          ),
          minChildSize: 0.69,
          initialChildSize: 0.69,
        ),
      ],
    );
  }
}

class _FullBodyPage extends StatelessWidget {
  final ProductDetailsEntity productEntity;
  final ScrollController scrollController;

  const _FullBodyPage({
    required this.productEntity,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: const BorderRadiusDirectional.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 20,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadiusDirectional.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Bounce(
                    onTap: () => AppRouter.push(
                      SimpleProviderDetailsPage(
                        providerEntity: productEntity.provider,
                      ),
                    ),
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            "${productEntity.provider.name}",
                            maxLines: 1,
                            style: TextStyles.semiBold14.copyWith(
                              color: Colors.white,
                              decoration: TextDecoration.underline,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 8,
                          child: Icon(
                            Icons.arrow_forward,
                            color: AppColors.primary,
                            size: 8,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.star_rate_rounded,
                      color: AppColors.warning500,
                    ),
                    const SizedBox(
                      width: 3,
                    ),
                    Text(
                      productEntity.averageRating,
                      style: TextStyles.medium14.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      width: 2,
                    ),
                    Text(
                      "(${productEntity.reviewsCount} ${appLocalizer.rate})",
                      style: TextStyles.regular14.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20).copyWith(bottom: 0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadiusDirectional.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: SizedBox(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: [
                      CardContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productEntity.category.name,
                              style: TextStyles.regular14.copyWith(
                                color: AppColors.text2,
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    productEntity.title,
                                    style: TextStyles.semiBold16,
                                  ),
                                ),
                                Column(
                                  children: [
                                    RiyalPriceText(
                                      price: productEntity.discountPrice ??
                                          productEntity.price,
                                      priceTextStyle:
                                          TextStyles.semiBold17.copyWith(
                                        color: AppColors.secondary400,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (productEntity.discountPrice != null)
                                      RiyalPriceText(
                                        price: productEntity.price,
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
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              appLocalizer.description,
                              style: TextStyles.semiBold14,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: ExpandableText(
                                text: productEntity.description,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (productEntity.comments.isNotEmpty)
                        const SizedBox(
                          height: 12,
                        ),
                      if (productEntity.comments.isNotEmpty)
                        CardContainer(
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    appLocalizer.comments,
                                    style: TextStyles.semiBold16,
                                  ),
                                  TextButton(
                                    onPressed: () => AppRouter.push(
                                      _ShowAllCommentsPage(
                                        allComments: productEntity.comments,
                                      ),
                                    ),
                                    child: Text(
                                      appLocalizer.showMore,
                                      style: TextStyles.semiBold14.copyWith(
                                        color: AppColors.greyColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (productEntity.comments.isNotEmpty)
                                SizedBox(
                                  height: 100,
                                  child: _CommentsPageView(
                                    allComments:
                                        productEntity.comments.take(5).toList(),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      if (productEntity.relatedProducts.isNotEmpty)
                        const SizedBox(
                          height: 12,
                        ),
                      if (productEntity.relatedProducts.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              appLocalizer.relatedProducts,
                              style: TextStyles.semiBold16,
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 231,
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                              ),
                              itemBuilder: (ctx, index) => ProductCard(
                                item: productEntity.relatedProducts[index],
                              ),
                              itemCount: productEntity.relatedProducts.length,
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  final ProductDetailsEntity productDetailsEntity;
  const _ImageCarousel({
    required this.productDetailsEntity,
  });

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  List<String>? items;

  final PageController _controller = PageController();
  int currentPage = 0;
  Timer? _timer;
  @override
  void initState() {
    super.initState();
    items = widget.productDetailsEntity.gallery.map((e) => e.url).toList();
    _controller.addListener(() {
      final page = _controller.page?.round() ?? 0;
      if (page != currentPage) {
        setState(() {
          currentPage = page;
          resetTimer();
        });
      }
    });
    automaticScrollEveryFiveSec();
  }

  void automaticScrollEveryFiveSec() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (currentPage < items!.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }
      _controller.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void resetTimer() {
    _timer?.cancel();
    automaticScrollEveryFiveSec();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: PageView.builder(
            controller: _controller,
            itemCount: items?.length ?? 0,
            itemBuilder: (context, index) => AppImage(
              path: items?[index] ?? "",
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  height: 32,
                  child: IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                          AppColors.textInverted.withAlpha(50)),
                    ),
                    onPressed: () => AppRouter.pop(
                      data: widget.productDetailsEntity.isFavorite,
                    ),
                    icon: Transform.scale(
                      scale: 1.5,
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 32,
                  height: 32,
                  child: IconButton(
                    style: ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll(AppColors.textInverted),
                    ),
                    onPressed: () {
                      if (AppAuthenticationBloc.of(context).isGuest) {
                        GuestBottomSheet.show(context);
                        return;
                      }
                      context
                          .read<ProductDetailsCubit>()
                          .toggleFavorite(widget.productDetailsEntity.id);
                      setState(() {
                        widget.productDetailsEntity.isFavorite =
                            !widget.productDetailsEntity.isFavorite;
                      });
                    },
                    icon: Icon(
                      widget.productDetailsEntity.isFavorite
                          ? Icons.bookmark : Icons.bookmark_border,
                      color: AppColors.red800,
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                SizedBox(
                  width: 32,
                  height: 32,
                  child: IconButton(
                    style: ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll(AppColors.textInverted),
                    ),
                    onPressed: () {
                      onShare(widget.productDetailsEntity.shareUrl);
                    },
                    icon: AppSvgIcon(
                      path: AppIcons.shareIc,
                      size: 21,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 30,
          left: 0,
          right: 0,
          child: Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  items?.length ?? 0,
                  (index) => Bounce(
                    onTap: () => setState(() {
                      currentPage = index;
                      _controller.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 2,
                      ),
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          color: Colors.white,
                          width: 1.90,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: AppImage(
                              path: items![index],
                              radius: 6,
                            ),
                          ),
                          Positioned.fill(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: currentPage == index
                                    ? AppColors.text.withAlpha(0)
                                    : AppColors.text.withAlpha(179),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void onShare(
    String url,
  ) {
    ShareUtils.shareUri(
      url,
    );
  }
}

class _CardWidget extends StatelessWidget {
  const _CardWidget({
    required this.children,
    required this.title,
  });
  final List<Widget> children;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.grey2Color,
          )),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyles.medium16,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ],
      ),
    );
  }
}

class _TileWidget extends StatelessWidget {
  const _TileWidget({
    this.icon,
    required this.children,
    this.hasSeperator = false,
    this.centerchildren = false,
  });
  final String? icon;
  final List<Widget> children;
  final bool hasSeperator;
  final bool centerchildren;

  @override
  Widget build(BuildContext context) {
    // Create a new list where each item is followed by a separator
    final List<Widget> items = [];
    for (int i = 0; i < children.length; i++) {
      items.add(children[i]);
      if (i != children.length - 1 && hasSeperator) {
        items.add(const Text(
          '-',
          style: TextStyles.medium14,
        ));
      }
    }
    return Row(
      children: [
        Expanded(
          child: Stack(
            alignment: AlignmentDirectional.centerStart,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsetsDirectional.only(
                  start: icon != null ? 21 : 0,
                ),
                margin: const EdgeInsetsDirectional.only(
                  start: 19,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: centerchildren
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Wrap(runSpacing: 2, spacing: 2, children: items),
                  ],
                ),
              ),
              if (icon != null)
                Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderColor),
                    shape: BoxShape.circle,
                    color: const Color(0xffF7F8FA),
                  ),
                  child: Center(
                    child: AppSvgIcon(
                      path: icon!,
                      size: 16,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CommentsPageView extends StatefulWidget {
  final List<CommentEntity> allComments;
  const _CommentsPageView({
    required this.allComments,
  });

  @override
  State<_CommentsPageView> createState() => _CommentsPageViewState();
}

class _CommentsPageViewState extends State<_CommentsPageView> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: widget.allComments.length,
            itemBuilder: (context, index) => _CommentCard(
              comment: widget.allComments[index],
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Wrap(
            alignment: WrapAlignment.center,
            runAlignment: WrapAlignment.center,
            children: List.generate(
              widget.allComments.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(
                  horizontal: 4,
                ),
                width: _currentIndex == i ? 16 : 4,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: _currentIndex == i
                      ? AppColors.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: _currentIndex == i
                        ? Colors.transparent
                        : AppColors.greyColor,
                    width: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CommentCard extends StatelessWidget {
  final CommentEntity comment;
  final int? maxLines;
  const _CommentCard({required this.comment, this.maxLines = 2});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            Text(
              comment.user,
              style: TextStyles.medium16,
            ),
            const Spacer(),
            ...List.generate(
              comment.rate,
              (i) => Icon(
                Icons.star_rounded,
                color: AppColors.warning500,
              ),
            ),
            Text(
              "(${comment.rate} / 5)",
              textDirection: TextDirection.ltr,
              style: TextStyles.regular14.copyWith(
                color: AppColors.greyColor,
              ),
              textAlign: TextAlign.right,
            ),
          ],
        ),
        const SizedBox(
          height: 8,
        ),
        Flexible(
          child: Text(
            comment.comment,
            textAlign: TextAlign.start,
            overflow: maxLines != null ? TextOverflow.ellipsis : null,
            maxLines: maxLines,
          ),
        ),
        const SizedBox(
          height: 16,
        ),
      ],
    );
  }
}

class _ShowAllCommentsPage extends StatelessWidget {
  final List<CommentEntity> allComments;
  const _ShowAllCommentsPage({required this.allComments});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.comments,
          style: TextStyles.semiBold16,
        ),
      ),
      body: CustomScrollView(
        scrollBehavior: const BouncingScrollBehavior(),
        slivers: [
          SliverAnimatedList(
            initialItemCount: allComments.length,
            itemBuilder: (context, index, animation) => SizeTransition(
              sizeFactor: animation,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                margin: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.grey2Color,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _CommentCard(
                  comment: allComments[index],
                  maxLines: null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddToCartWidget extends StatefulWidget {
  final ProductDetailsEntity productDetailsEntity;
  const _AddToCartWidget({
    required this.productDetailsEntity,
  });

  @override
  State<_AddToCartWidget> createState() => _AddToCartWidgetState();
}

class _AddToCartWidgetState extends State<_AddToCartWidget> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Row(
            children: [
              IconButton(
                style: const ButtonStyle(
                  side: WidgetStatePropertyAll(
                    BorderSide(
                      color: Color(0xffE9EAEB),
                    ),
                  ),
                ),
                onPressed: () => setState(() {
                  quantity++;
                }),
                icon: const Icon(
                  Icons.add,
                  size: 20,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                quantity.toString(),
              ),
              const SizedBox(
                width: 10,
              ),
              IconButton(
                style: const ButtonStyle(
                  side: WidgetStatePropertyAll(
                    BorderSide(
                      color: Color(0xffE9EAEB),
                    ),
                  ),
                ),
                onPressed: () => setState(() {
                  if (quantity > 1) {
                    quantity--;
                  }
                }),
                icon: const Icon(
                  Icons.remove,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
              builder: (context, state) {
                if (state.addToCart.isLoading) {
                  return const SizedBox(
                    height: 50,
                    child: SpinKitLoadingWidget(),
                  );
                }
                return AppButton(
                  leading: const Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: 8,
                    ),
                    child: Icon(
                      Iconsax.bag_2,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  buttonColor: AppColors.primary,
                  text: appLocalizer.addToCart,
                  textStyle: TextStyles.semiBold16.copyWith(
                    color: AppColors.textInverted,
                  ),
                  onPressed: () {
                    if (AppAuthenticationBloc.of(context).isGuest) {
                      GuestBottomSheet.show(context);
                      return;
                    }
                    context.read<ProductDetailsCubit>().addToCart(
                          AddToCartParams(
                            productID: widget.productDetailsEntity.id,
                            quantity: quantity,
                          ),
                        );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
