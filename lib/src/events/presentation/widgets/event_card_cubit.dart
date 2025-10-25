import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/data/repo/events_repo_impl.dart';
import 'package:balacona/src/events/domain/use_cases/toggle_favorite_event_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventCardCubit extends Cubit<Async<String>> {
  EventCardCubit() : super(const Async.initial());
  final ToggleFavoriteEventUseCase _toggleFavoriteEventUseCase =
      ToggleFavoriteEventUseCase(
    EventsRepoImpl(
      DioHelper(),
    ),
  );
  void toggleFavorite(int eventID) async {
    emit(const Async.loading());
    final results = await _toggleFavoriteEventUseCase(eventID);
    results.fold(
      (failure) {
        emit(Async.failure(failure));
      },
      (success) {
        emit(Async.success(success));
      },
    );
  }

  @override
  void emit(Async<String> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
