import 'dart:async';

import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_page.dart';
import 'package:balacona/material/sliver/sliver_presistent_header_custom_delegate.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/common/presentation/app_styled_radio_button/app_styled_radio_button.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/products/domain/entities/get_products_params.dart';
import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:balacona/src/products/presentation/all_products/all_products_cubit.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_filter_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
part 'widgets/product_search_field.dart';
part 'widgets/product_filter_dialog.dart';

class AllProductsPage extends StatelessWidget {
  static const routeName = "/AllProductsPage";
  final cubit = AllProductsCubit();
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  AllProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              end: 15,
            ),
            child: IconButton(
              onPressed: () async {
                final res = await ProductFilterDialog.show(
                  context,
                  params: GetProductsParams.fromJson(
                    cubit.queryParameters ?? {},
                  ),
                );
                if (res != null) {
                  cubit.queryParameters = res.toMap();
                  _searchController.text = res.search ?? "";
                  cubit.loadInitial();
                }
              },
              icon: const Icon(Iconsax.setting_4_copy),
            ),
          ),
        ],
        title: Text(
          appLocalizer.shopNow,
          style: TextStyles.semiBold16,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => cubit.loadInitial(),
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 20,
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              floating: true,
              delegate: SliverPersistentHeaderCustomDelegate(
                widget: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: NoScrollOnFocus(
                    child: _ProductSearchField(
                      controller: _searchController,
                      onSearch: (e) {
                        cubit.queryParameters = GetProductsParams.fromJson(
                          cubit.queryParameters ?? {},
                        )
                            .copyWith(
                              search: e,
                            )
                            .toMap();
                        cubit.loadInitial();
                      },
                    ),
                  ),
                ),
              ),
            ),
            PaginatedSliverGrid(
              controller: _scrollController,
              cubit: cubit,
              itemBuilder: (ctx, item) => ProductCard(
                item: item,
              ),
              itemLoadingWidget: Skeletonizer(
                child: ProductCard(
                  item: ShopNowProductEntity.example,
                ),
              ),
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 231,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
