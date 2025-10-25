import 'package:balacona/core/core.dart';
import 'package:balacona/material/paginated_scroll_view/domain/entities/paginated_entity.dart';
import 'package:balacona/material/paginated_scroll_view/domain/use_cases/fetch_pagination_data_use_case.dart';

abstract class PaginationRepository {
  DomainServiceType<PagedResponse<T>> fetchPaginated<T>(
      PaginatedParams<T> params);
}
