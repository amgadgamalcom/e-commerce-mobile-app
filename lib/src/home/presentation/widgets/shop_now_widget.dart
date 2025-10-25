part of '../home_page.dart';

class _ShopNowWidget extends StatelessWidget {
  const _ShopNowWidget();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: kPadding.copyWith(top: 0, bottom: 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    appLocalizer.shopNow,
                    style: TextStyles.bold14,
                  ),
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) =>
                      previous.mainProducts != current.mainProducts,
                  builder: (context, state) {
                    if (state.mainProducts.isSuccess &&
                        state.mainProducts.data!.isNotEmpty) {
                      return TextButton(
                        onPressed: () =>
                            AppRouter.pushNamed(AllProductsPage.routeName),
                        child: Text(
                          appLocalizer.showMore,
                          style: TextStyles.regular12.copyWith(
                            color: AppColors.text2,
                          ),
                        ),
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 20,
              bottom: 6,
            ),
            child: _ProductsListView(),
          ),
        ],
      ),
    );
  }
}

class _ProductsListView extends StatelessWidget {
  final List<ShopNowProductEntity> items = [
    ShopNowProductEntity.example,
    ShopNowProductEntity.example,
    ShopNowProductEntity.example,
    ShopNowProductEntity.example,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (previous, current) =>
            previous.mainProducts != current.mainProducts,
        builder: (context, state) {
          if (state.mainProducts.isFailure) {
            return AppFailWidget(
              onRetry: () => context.read<HomeCubit>().getHomeData(),
            );
          } else if (state.mainProducts.isLoading) {
            return Skeletonizer(
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.48),
                itemCount: items.length,
                padEnds: false,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsetsDirectional.only(
                      end: 16,
                    ),
                    child: ProductCard(
                      item: items[index],
                    ),
                  );
                },
              ),
            );
          } else if (state.mainProducts.isSuccess &&
              state.mainProducts.data!.isNotEmpty) {
            return PageView.builder(
              controller: PageController(viewportFraction: 0.48),
              itemCount: state.mainProducts.data!.length,
              padEnds: false,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsetsDirectional.only(
                    end: 16,
                  ),
                  child: ProductCard(
                    item: state.mainProducts.data![index],
                  ),
                );
              },
            );
          } else if (state.mainProducts.isSuccess &&
              state.mainProducts.data!.isEmpty) {
            return Center(
              child: Text(
                appLocalizer.noData,
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
