part of "categories_page.dart";

class _MainCategoriesWidget extends StatefulWidget {
  final List<MainCategoryEntity> allItems;
  const _MainCategoriesWidget(
    this.allItems,
  );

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
            CategoryGridView(
              allItems: widget.allItems,
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryGridView extends StatelessWidget {
  final List<MainCategoryEntity> allItems;
  const CategoryGridView({
    super.key,
    required this.allItems,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double totalWidth = constraints.maxWidth;
        const double smallWidth = 118;
        const double spacing = 16;
        final double largeWidth = totalWidth - smallWidth - spacing;
        const double tileHeight = 100;
        return SizedBox(
          height: (tileHeight + spacing) * ((allItems.length / 2).ceil()) + 20,
          child: ListView.builder(
            itemCount: (allItems.length / 2).ceil(),
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, rowIndex) {
              final int i = rowIndex * 2;
              final bool isLastSingle = i + 1 >= allItems.length;
              if (isLastSingle) {
                final item = allItems[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: spacing),
                  child: Center(
                    child: SizedBox(
                      width: totalWidth,
                      height: tileHeight,
                      child: _CategoryCard(item: item, width: totalWidth),
                    ),
                  ),
                );
              }

              final item1 = allItems[i];
              final item2 = allItems[i + 1];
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
                          width: isEvenRow ? smallWidth : largeWidth),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: isEvenRow ? largeWidth : smallWidth,
                      height: tileHeight,
                      child: _CategoryCard(
                          item: isEvenRow ? item2 : item1,
                          width: isEvenRow ? largeWidth : smallWidth),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.item,
    required this.width,
  });
  final MainCategoryEntity item;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Bounce(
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
    );
  }
}
