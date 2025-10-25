import 'package:balacona/core/core.dart';
import 'package:balacona/material/paginated_scroll_view/domain/repositories/pagination_repo.dart';
import 'package:balacona/material/paginated_scroll_view/domain/use_cases/fetch_pagination_data_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class PaginatedCubit<T> extends Cubit<Async<List<T>>> {
  final FetchPaginatedDataUseCase<T> useCase = FetchPaginatedDataUseCase<T>(
    GetIt.instance.get<PaginationRepository>(),
  );
  final String endpoint;
  final T Function(Map<String, dynamic>) fromJson;
  Map<String, dynamic>? queryParameters;

  PaginatedCubit({
    required this.endpoint,
    required this.fromJson,
    this.queryParameters,
  }) : super(const Async.initial());

  final List<T> _items = [];
  Map<String, dynamic>? fullJson;
  int _currentPage = 1;
  bool _hasMore = true;
  bool get hasMore => _hasMore;
  List<T> get items => _items;

  Future<void> loadInitial() async {
    _currentPage = 1;
    _hasMore = true;
    _items.clear();
    fullJson = null;
    emit(const Async.loading());
    await _fetch();
  }

  Future<void> loadMore() async {
    if (state.isLoading || !_hasMore) return;
    await _fetch();
  }

  Future<void> _fetch() async {
    emit(const Async.loading());
    final result = await useCase(PaginatedParams<T>(
      endpoint: endpoint,
      page: _currentPage,
      fromJson: fromJson,
      queryParams: queryParameters,
    ));

    result.fold(
      (failure) {
        emit(Async<List<T>>.failure(failure));
      },
      (response) {
        _items.addAll(response.data);
        _hasMore = response.meta.hasNextPage;
        _currentPage++;
        fullJson = response.fullJson;
        emit(Async<List<T>>.success(_items));
      },
    );
  }
  // implment copy with

  PaginatedCubit<T> copyWith({
    String? endpoint,
    T Function(Map<String, dynamic>)? fromJson,
    Map<String, dynamic>? queryParameters,
  }) {
    return PaginatedCubit<T>(
      endpoint: endpoint ?? this.endpoint,
      fromJson: fromJson ?? this.fromJson,
      queryParameters: queryParameters ?? this.queryParameters,
    );
  }

  @override
  void emit(Async<List<T>> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
