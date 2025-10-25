import 'package:balacona/core/core.dart';
import 'package:balacona/material/paginated_scroll_view/domain/entities/paginated_entity.dart';
import 'package:balacona/material/paginated_scroll_view/domain/repositories/pagination_repo.dart';
import 'package:balacona/material/paginated_scroll_view/domain/use_cases/fetch_pagination_data_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: PaginationRepository)
class PaginationRepoImpl extends PaginationRepository {
  final DioHelper _dioHelper;
  PaginationRepoImpl(this._dioHelper);

  @override
  DomainServiceType<PagedResponse<T>> fetchPaginated<T>(
      PaginatedParams<T> params) async {
    return failureCollect(() async {
      if (params.endpoint == "") {
        await Future.delayed(const Duration(seconds: 2));
        return Right(PagedResponse<T>.fromJson({
          "data": [
            {
              "id": 0,
            },
            {
              "id": 0,
            },
            {
              "id": 0,
            },
            {
              "id": 0,
            },
            {
              "id": 0,
            },
          ],
          "meta": {
            "current_page": params.page,
            "last_page": 1,
          }
        }, params.fromJson));
      }

      final results = await _dioHelper.get(
        url: params.endpoint,
        queryParameters: {
          "page": params.page,
          ...?params.queryParams,
        },
      );
      return Right(PagedResponse<T>.fromJson(
        results,
        params.fromJson,
      ));
    });
  }
}
