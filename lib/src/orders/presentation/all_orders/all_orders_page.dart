import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_cubit.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_state.dart';
import 'package:balacona/src/orders/presentation/order_details/events/event_order_details_page.dart';
import 'package:balacona/src/orders/presentation/order_details/products/product_order_details_page.dart';
import 'package:balacona/src/orders/presentation/widgets/all_orders_events_filter_dialog.dart';
import 'package:balacona/src/orders/presentation/widgets/all_orders_products_filter_dialog.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AllOrdersPage extends StatefulWidget {
  static const routeName = '/AllOrdersPage';

  const AllOrdersPage({super.key});

  @override
  State<AllOrdersPage> createState() => _AllOrdersPageState();
}

class _AllOrdersPageState extends State<AllOrdersPage> {
  @override
  void initState() {
    super.initState();
    context.read<AllOrdersCubit>().loadAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              end: 15,
            ),
            child: BlocBuilder<AllOrdersCubit, AllOrdersState>(
              builder: (ctx, state) {
                return IconButton(
                  onPressed: () async => await onFilterClicked(ctx, state),
                  icon: const Icon(Iconsax.setting_4_copy),
                );
              },
            ),
          ),
        ],
        title: Text(
          appLocalizer.myOrders,
        ),
      ),
      body: DefaultTabController(
        length: 2,
        child: BlocBuilder<AllOrdersCubit, AllOrdersState>(
          builder: (ctx, state) {
            return Column(
              children: [
                const SizedBox(
                  height: 16,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primary50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  child: TabBar(
                    padding: const EdgeInsets.all(
                      4,
                    ),
                    unselectedLabelStyle:
                        TextStyles.semiBold14.copyWith(color: AppColors.text2),
                    labelStyle:
                        TextStyles.semiBold14.copyWith(color: Colors.black),
                    dividerHeight: 0,
                    indicator: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    onTap: (index) => setMode(index, ctx),
                    tabs: [
                      Tab(
                        text: appLocalizer.products,
                      ),
                      Tab(
                        text: appLocalizer.events,
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: IndexedStack(
                    index: state.mode.index,
                    children: [
                      RefreshIndicator(
                        onRefresh: () async =>
                            ctx.read<AllOrdersCubit>().loadProductOrders(),
                        child: const CustomScrollView(
                          slivers: [_ProductsFragment()],
                        ),
                      ),
                      RefreshIndicator(
                        onRefresh: () async =>
                            ctx.read<AllOrdersCubit>().loadEventOrders(),
                        child: const CustomScrollView(
                          slivers: [_EventsFragment()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void setMode(int index, BuildContext ctx) =>
      ctx.read<AllOrdersCubit>().setMode(
            index == 0 ? OrdersMode.products : OrdersMode.events,
          );

  Future<void> onFilterClicked(BuildContext ctx, AllOrdersState state) async {
    if (state.mode == OrdersMode.products) {
      final results = await AllOrdersProductsFilterDialog.show(
        ctx,
        params: state.productsParams,
      );
      if (results != null && ctx.mounted) {
        ctx.read<AllOrdersCubit>().setNewProductsParams(results);
      }
    } else if (state.mode == OrdersMode.events) {
      final results = await AllOrdersEventsFilterDialog.show(
        ctx,
        params: state.eventsParams,
      );
      if (results != null && ctx.mounted) {
        ctx.read<AllOrdersCubit>().setNewEventsParams(results);
      }
    }
  }
}

class _ProductsFragment extends StatelessWidget {
  const _ProductsFragment();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllOrdersCubit, AllOrdersState>(
      builder: (context, state) {
        return _ListViewBuilder<OrderDetailsEntity>(
          state: state.productOrders,
          padding: const EdgeInsets.all(20),
          emptyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppSvgIcon(
                path: AppIcons.emptyOrders,
                height: 176,
              ),
              Text(
                appLocalizer.noOrdersYet,
                style: TextStyles.medium20,
              ),
            ],
          ),
          onFailureRetry: () =>
              context.read<AllOrdersCubit>().loadProductOrders(),
          loadingWidget: Padding(
            padding: const EdgeInsets.all(20),
            child: Skeletonizer(
              child: _ProductCard(
                entity: ProductOrderDetailsModel.example,
              ),
            ),
          ),
          itemBuilder: (ctx, item) => _ProductCard(
            entity: item as ProductOrderDetailsModel,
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
    return BlocBuilder<AllOrdersCubit, AllOrdersState>(
      builder: (context, state) {
        return _ListViewBuilder<OrderDetailsEntity>(
          padding: const EdgeInsets.all(20),
          state: state.eventOrders,
          onFailureRetry: () =>
              context.read<AllOrdersCubit>().loadEventOrders(),
          emptyWidget: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppSvgIcon(
                path: AppIcons.emptyOrders,
                height: 176,
              ),
              Text(
                appLocalizer.noOrdersYet,
                style: TextStyles.medium20,
              ),
            ],
          ),
          loadingWidget: Padding(
            padding: const EdgeInsets.all(20),
            child: Skeletonizer(
              child: _EventCard(
                entity: EventOrderDetailsModel.example,
              ),
            ),
          ),
          itemBuilder: (ctx, item) => _EventCard(
            entity: item as EventOrderDetailsModel,
          ),
        );
      },
    );
  }
}

class _EventCard extends StatelessWidget {
  final EventOrderDetailsModel entity;
  const _EventCard({
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final results = await AppRouter.pushNamed(
          EventOrderDetailsPage.routeName,
          arguments: entity,
        );
        if (results != null && results == true && context.mounted) {
          context.read<AllOrdersCubit>().loadEventOrders();
        }
      },
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.borderColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          spacing: 12,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entity.event.festivalProvider.name,
                        style: TextStyles.bold14,
                      ),
                      Text(
                        "${appLocalizer.orderNumber} #${entity.serialNumber}",
                        style: TextStyles.regular14.copyWith(
                          color: AppColors.text2,
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusFeatureBadge(
                  orderStatus: entity.status,
                ),
              ],
            ),
            const Divider(),
            Column(
              spacing: 8,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Bounce(
                      onTap: () => copyToClipboard(
                        context,
                        entity.serialNumber,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4,
                        children: [
                          AppSvgIcon(
                            path: AppIcons.copyIc,
                            size: 16,
                          ),
                          Hero(
                            tag: entity.serialNumber,
                            child: Text(
                              "${appLocalizer.orderNumber} #${entity.serialNumber}",
                              style: TextStyles.regular14.copyWith(
                                color: AppColors.text2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    RiyalPriceText(
                      price: entity.totalIncludesTax.toString(),
                      currencyTextStyle: TextStyles.bold14.copyWith(
                        color: AppColors.primary,
                      ),
                      priceTextStyle: TextStyles.bold14.copyWith(
                        color: AppColors.secondary400,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatDateTime(entity.createdAt),
                      style: TextStyles.regular14.copyWith(
                        color: AppColors.text2,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          appLocalizer.orderDetails,
                          style: TextStyles.bold14.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(
                          width: 16,
                          child: Icon(
                            Icons.arrow_right,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

void copyToClipboard(BuildContext context, String text) async {
  await Clipboard.setData(
    ClipboardData(text: text),
  );
  if (context.mounted) {
    AppToasts.success(context, message: appLocalizer.copiedSuccessfully);
  }
}

class _ProductCard extends StatefulWidget {
  final ProductOrderDetailsModel entity;
  const _ProductCard({
    required this.entity,
  });

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  late ProductOrderDetailsModel entity;
  @override
  void initState() {
    entity = widget.entity;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final results = await AppRouter.pushNamed(
          ProductOrderDetailsPage.routeName,
          arguments: entity.id,
        );
        if (results != null &&
            results.runtimeType == ProductOrderDetailsModel &&
            context.mounted) {
          setState(() {
            entity = results as ProductOrderDetailsModel;
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 12,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.borderColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          spacing: 12,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${entity.systemStore.name}",
                        style: TextStyles.bold14,
                      ),
                      Hero(
                        tag: widget.entity.serialNumber,
                        child: Text(
                          "${appLocalizer.orderNumber} #${entity.serialNumber}",
                          style: TextStyles.regular14.copyWith(
                            color: AppColors.text2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                _StatusFeatureBadge(
                  orderStatus: entity.status,
                ),
              ],
            ),
            const Divider(),
            Column(
              spacing: 8,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      appLocalizer.total,
                      style: TextStyles.regular14.copyWith(
                        color: AppColors.text2,
                      ),
                    ),
                    RiyalPriceText(
                      price: entity.totalIncludesTax,
                      currencyTextStyle: TextStyles.bold14.copyWith(
                        color: AppColors.primary,
                      ),
                      priceTextStyle: TextStyles.bold14.copyWith(
                        color: AppColors.secondary400,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatDateTime(entity.createdAt),
                      style: TextStyles.regular14.copyWith(
                        color: AppColors.text2,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          appLocalizer.orderDetails,
                          style: TextStyles.bold14.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(
                          width: 16,
                          child: Icon(
                            Icons.arrow_right,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

String formatDateTime(DateTime dateTime) {
  final day = DateFormat('d', getLocale.languageCode).format(dateTime);
  final month = DateFormat('MMMM', getLocale.languageCode).format(dateTime);
  final time = DateFormat('h:mm a', getLocale.languageCode).format(dateTime);

  return '$day $month . $time';
}

class _StatusFeatureBadge extends StatelessWidget {
  final AllOrdersStatusTypes orderStatus;
  const _StatusFeatureBadge({
    required this.orderStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
        horizontal: 11.5,
      ),
      decoration: BoxDecoration(
        color: orderStatus.textColor.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        orderStatus.title,
        style: TextStyles.regular13.copyWith(
          color: orderStatus.textColor,
        ),
      ),
    );
  }
}

class _ListViewBuilder<T> extends StatefulWidget {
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
  State<_ListViewBuilder<T>> createState() => _ListViewBuilderState<T>();
}

class _ListViewBuilderState<T> extends State<_ListViewBuilder<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.controller ?? ScrollController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (widget.state.isLoading) {
          if (widget.loadingWidget != null) {
            return SliverToBoxAdapter(child: widget.loadingWidget!);
          } else {
            return const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: SpinKitLoadingWidget()),
              ),
            );
          }
        }

        if (widget.state.isFailure) {
          if (widget.failureWidget != null) {
            return SliverFillRemaining(
              child: widget.failureWidget,
            );
          } else {
            return SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: AppFailWidget(
                  onRetry: widget.onFailureRetry,
                ),
              ),
            );
          }
        }

        final items = widget.state.data;
        if (items?.isEmpty == true) {
          return SliverFillRemaining(
            child: widget.emptyWidget ?? Text(appLocalizer.noData),
          );
        }
        return SliverPadding(
          padding: widget.padding ?? EdgeInsets.zero,
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return widget.itemBuilder(context, items[index]);
              },
              childCount: items!.length,
            ),
          ),
        );
      },
    );
  }
}
