import 'dart:async';

import 'package:balacona/core/core.dart';
import 'package:balacona/material/auth_states/guest_bottom_sheet.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_page.dart';
import 'package:balacona/material/sliver/sliver_presistent_header_custom_delegate.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/events/presentation/all_events/events_cubit.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_page.dart';
import 'package:balacona/src/events/presentation/widgets/event_card_cubit.dart';
import 'package:balacona/src/events/presentation/widgets/event_filter_dialog.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
part '../widgets/event_card.dart';
part '../widgets/event_search_field.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  final _searchController = TextEditingController();
  final _pageController = ScrollController();
  @override
  void initState() {
    super.initState();
    if (!AppAuthenticationBloc.of(context).isGuest) {
      context.read<EventsCubit>().loadInitial();
    }
  }

  @override
  void dispose() {
    super.dispose();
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
            child: IconButton(
              onPressed: () async {
                final result = await EventFilterDialog.show(
                  context,
                  cubit: context.read<EventsCubit>(),
                  params: context.read<EventsCubit>().getParams(),
                );
                if (context.mounted && result != null) {
                  context.read<EventsCubit>().setParams(result);
                }
              },
              icon: const Icon(Iconsax.setting_4_copy),
            ),
          ),
        ],
        centerTitle: true,
        title: Text(
          appLocalizer.eventsBooking,
          style: TextStyles.semiBold16,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<EventsCubit>().loadInitial(),
        child: CustomScrollView(
          controller: _pageController,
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
                    child: _EventSearchField(
                      controller: _searchController,
                      onSearch: (e) {
                        context.read<EventsCubit>().setParams(context
                            .read<EventsCubit>()
                            .getParams()
                            .copyWith(search: e));
                      },
                    ),
                  ),
                ),
              ),
            ),
            PaginatedSliverListView(
              padding: const EdgeInsets.all(20),
              cubit: context.read<EventsCubit>(),
              controller: _pageController,
              itemLoadingWidget: Skeletonizer(
                child: EventCard(
                  model: EventsEntity.example,
                ),
              ),
              itemBuilder: (context, item) => EventCard(
                model: item,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
