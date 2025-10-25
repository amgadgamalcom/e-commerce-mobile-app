part of "../home_page.dart";

class _MainCategoriesWidget extends StatefulWidget {
  const _MainCategoriesWidget();

  @override
  State<_MainCategoriesWidget> createState() => __MainCategoriesWidgetState();
}

class __MainCategoriesWidgetState extends State<_MainCategoriesWidget> {
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: kPadding,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    appLocalizer.mainCategories,
                    style: TextStyles.bold14,
                  ),
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (ctx, state) {
                    if (state.mainCategories.data?.isNotEmpty == true) {
                      return TextButton(
                        onPressed: () => AppRouter.pushNamed(
                          AppRoutes.categoriesPage,
                          arguments: state.mainCategories.data,
                        ),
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
            BlocBuilder<HomeCubit, HomeState>(
              builder: (ctx, state) {
                if (state.mainCategories.isFailure) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 50,
                      horizontal: 20,
                    ),
                    child: Center(
                      child: AppFailWidget(
                        onRetry: () {
                          context.read<HomeCubit>().getHomeData();
                        },
                      ),
                    ),
                  );
                }
                if (state.mainCategories.isLoading) {
                  return CategoryGridView(
                    isLoading: true,
                    allItems: [
                      MainCategoryEntity.example,
                      MainCategoryEntity.example,
                      MainCategoryEntity.example,
                      MainCategoryEntity.example,
                    ],
                  );
                } else if (state.mainCategories.data?.isEmpty == true) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(appLocalizer.noData),
                  );
                } else if (state.mainCategories.isSuccess && state.mainCategories.data?.isNotEmpty == true) {
                  return CategoryGridView(
                    allItems: state.mainCategories.data!,
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryGridView extends StatelessWidget {
  final List<MainCategoryEntity> allItems;
  final bool isLoading;
  const CategoryGridView({
    super.key,
    required this.allItems,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    // return LayoutBuilder(
    //   builder: (context, constraints) => StaggeredGridView.count(
    //     crossAxisCount: 2,
    //     shrinkWrap: true,
    //     physics: const NeverScrollableScrollPhysics(),
    //     children: allItems
    //         .map((item) => _CategoryCard(
    //               item: item,
    //               isLoading: isLoading,
    //               width: 200, // Placeholder, actual width will be set in LayoutBuilder
    //             ))
    //         .toList(),
    //   ),
    // );
    return LayoutBuilder(
      
      builder: (context, constraints) {
        final double totalWidth = constraints.maxWidth;
        const double smallWidth = 118;
        const double spacing = 16;
        final double largeWidth = totalWidth - smallWidth - spacing;
        const double tileHeight = 100;
        final items = allItems.take(6).toList();
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: (items.length / 2).ceil(),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, rowIndex) {
            final int i = rowIndex * 2;
            final bool isLastSingle = i + 1 >= items.length;
            if (isLastSingle) {
              final item = items[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: spacing),
                child: Center(
                  child: SizedBox(
                    width: totalWidth,
                    height: tileHeight,
                    child: _CategoryCard(
                      item: item,
                      isLoading: isLoading,
                      width: totalWidth,
                    ),
                  ),
                ),
              );
            }

            final item1 = items[i];
            final item2 = items[i + 1];
            final isEvenRow = rowIndex % 2 == 0;

            return Padding(
              padding: const EdgeInsets.only(bottom: spacing),
              child: Row(
                children: [
                  SizedBox(
                    width: isEvenRow ? smallWidth : largeWidth,
                    height: tileHeight,
                    child: _CategoryCard(
                      item: isEvenRow ? item1 : item2,
                      isLoading: isLoading,
                      width: isEvenRow ? smallWidth : largeWidth,
                    ),
                  ),
                  const SizedBox(width: spacing),
                  SizedBox(
                    width: isEvenRow ? largeWidth : smallWidth,
                    height: tileHeight,
                    child: _CategoryCard(
                      item: isEvenRow ? item2 : item1,
                      isLoading: isLoading,
                      width: isEvenRow ? largeWidth : smallWidth,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.item,
    required this.width,
    required this.isLoading,
  });
  final MainCategoryEntity item;
  final double width;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: Bounce(
        onTap: () => AppRouter.pushNamed(
          AppRoutes.providersPage,
          arguments: item,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(
                path: item.image,
              ),
              Container(
                color: Colors.black.withAlpha(102),
              ),
              Positioned.directional(
                textDirection: Directionality.of(context),
                start: 12,
                bottom: 12,
                child: Wrap(
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: width - 24,
                      ),
                      child: Text(
                        item.label,
                        style: TextStyles.medium18.copyWith(
                          color: AppColors.textInverted,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 2,
                      ),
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
