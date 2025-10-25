import 'dart:async';

import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/sliver/sliver_presistent_header_custom_delegate.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:balacona/src/providers/presentation/all_providers/providers_cubit.dart';
import 'package:balacona/src/providers/presentation/all_providers/widgets/provider_filter_dialog.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'widgets/provider_card_widget.dart';
part 'widgets/provider_search_field.dart';

class ProvidersPage extends StatelessWidget {
  static const routeName = "ProvidersPage";
  final MainCategoryEntity mainCategory;
  final _searchController = TextEditingController();

  ProvidersPage({
    super.key,
    required this.mainCategory,
  });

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
                final result = await ProviderFilterDialog.show(
                  context,
                  params: context.read<ProvidersCubit>().latestParams,
                );
                if (result != null) {
                  if (context.mounted) {
                    _searchController.text = result.search ?? "";
                    context.read<ProvidersCubit>().getAllProviders(result);
                  }
                }
              },
              icon: const Icon(Iconsax.setting_4_copy),
            ),
          ),
        ],
        title: Text(mainCategory.label),
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<ProvidersCubit>().getAllProviders(
              context.read<ProvidersCubit>().latestParams!,
            ),
        child: CustomScrollView(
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
                    child: _ProviderSearchField(
                      controller: _searchController,
                      onSearch: (e) {
                        final res = context
                            .read<ProvidersCubit>()
                            .latestParams!
                            .copyWith(
                              search: e,
                            );
                        context.read<ProvidersCubit>().getAllProviders(res);
                      },
                    ),
                  ),
                ),
              ),
            ),
            BlocBuilder<ProvidersCubit, Async<List<ProviderEntity>>>(
              builder: (context, state) {
                if (state.isLoading) {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (ctx, index) => Skeletonizer(
                        child: _ProviderCard(
                          providerModel: ProviderEntity.example,
                        ),
                      ),
                      childCount: 2,
                    ),
                  );
                } else if (state.isSuccess) {
                  if (state.data?.isEmpty == true) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(appLocalizer.noData),
                      ),
                    );
                  } else {
                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (ctx, index) => _ProviderCard(
                          providerModel: state.data![index],
                        ),
                        childCount: state.data!.length,
                      ),
                    );
                  }
                } else if (state.isFailure) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppImage(
                            path: AppImages.emptyStateProducts,
                            height: 180,
                          ),
                          AppFailWidget(
                            onRetry: () {
                              context.read<ProvidersCubit>().getAllProviders(
                                    GetProvidersParams(
                                        categoryId: mainCategory.id),
                                  );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return const SliverToBoxAdapter(child: SizedBox());
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
