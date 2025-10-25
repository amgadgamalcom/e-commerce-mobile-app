import 'package:balacona/core/core.dart';
import 'package:balacona/material/paginated_scroll_view/domain/entities/paginated_entity.dart';
import 'package:balacona/material/paginated_scroll_view/domain/repositories/pagination_repo.dart';

class FetchPaginatedDataUseCase<T>
    extends IUseCase<PagedResponse<T>, PaginatedParams<T>> {
  final PaginationRepository repository;
  FetchPaginatedDataUseCase(this.repository);

  @override
  DomainServiceType<PagedResponse<T>> call(PaginatedParams<T> params) {
    return repository.fetchPaginated(params);
  }
}

class PaginatedParams<T> {
  final String endpoint;
  final int page;
  final T Function(Map<String, dynamic>) fromJson;
  final Map<String, dynamic>? queryParams;
  PaginatedParams({
    required this.endpoint,
    required this.page,
    required this.fromJson,
    this.queryParams,
  });
}
