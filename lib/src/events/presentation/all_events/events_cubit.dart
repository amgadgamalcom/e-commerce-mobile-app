import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_cubit.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/events/domain/entities/get_events_params_entity.dart';

class EventsCubit extends PaginatedCubit<EventsEntity> {
  EventsCubit()
      : super(
          endpoint: "festivals",
          fromJson: (e) => EventsEntity.fromJson(e),
          queryParameters: const GetEventsParams().toMap(),
        );
  GetEventsParams getParams() {
    return GetEventsParams.fromJson(queryParameters ?? {});
  }

  void setParams(GetEventsParams params) {
    queryParameters = params.toMap();
    loadInitial();
  }
}
