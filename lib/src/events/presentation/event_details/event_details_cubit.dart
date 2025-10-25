import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/events/data/repo/events_repo_impl.dart';
import 'package:balacona/src/events/domain/use_cases/book_event_use_case.dart';
import 'package:balacona/src/events/domain/use_cases/get_event_details_use_case.dart';
import 'package:balacona/src/events/domain/use_cases/toggle_favorite_event_use_case.dart';
import 'package:balacona/src/events/presentation/event_details/event_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventDetailsCubit extends Cubit<EventDetailsState> {
  EventDetailsCubit() : super(const EventDetailsState());

  final GetEventDetailsUseCase _getEventDetailsUseCase = injector();
  final ToggleFavoriteEventUseCase _toggleFavoriteEventUseCase =
      ToggleFavoriteEventUseCase(
    EventsRepoImpl(
      DioHelper(),
    ),
  );
  final BookEventUseCase _bookEventUseCase = BookEventUseCase(
    EventsRepoImpl(
      DioHelper(),
    ),
  );
  Future<void> getEventDetails(int eventId) async {
    // Fetch event details and emit new state
    emit(state.copyWith(getData: const Async.loading()));
    final result = await _getEventDetailsUseCase(eventId);
    result.fold(
      (failure) => emit(state.copyWith(getData: Async.failure(failure))),
      (data) => emit(state.copyWith(getData: Async.success(data))),
    );
  }

  Future<void> getEventDetailsWithoutLoading(int eventId) async {
    // Fetch event details and emit new state
    final result = await _getEventDetailsUseCase(eventId);
    result.fold(
      (failure) => emit(state.copyWith(getData: Async.failure(failure))),
      (data) => emit(state.copyWith(getData: Async.success(data))),
    );
  }

  void toggleFavorite(int eventId) async {
    emit(state.copyWith(toggleFavorite: const Async.loading()));
    final results = await _toggleFavoriteEventUseCase(eventId);
    results.fold(
        (faulure) =>
            emit(state.copyWith(toggleFavorite: Async.failure(faulure))),
        (success) {
      getEventDetailsWithoutLoading(eventId);
      emit(
        state.copyWith(toggleFavorite: Async.success(success)),
      );
    });
  }

  void bookEvent(int eventId) async {
    emit(state.copyWith(bookEvent: const Async.loading()));
    final result = await _bookEventUseCase(eventId);
    result.fold(
      (failure) => emit(state.copyWith(bookEvent: Async.failure(failure))),
      (data) => emit(state.copyWith(bookEvent: Async.success(data))),
    );
  }

  @override
  void emit(EventDetailsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
