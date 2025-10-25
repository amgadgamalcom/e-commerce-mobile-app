import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/providers/domain/repositories/providers_repository.dart';
import 'package:injectable/injectable.dart';

import '../../../products/domain/entities/get_products_params.dart';

@Injectable()
class GetProvidersUseCase
    extends IUseCase<List<ProviderEntity>, GetProvidersParams> {
  final ProvidersRepository _repository;

  GetProvidersUseCase(this._repository);

  @override
  DomainServiceType<List<ProviderEntity>> call(
      GetProvidersParams params) async {
    return await _repository.getProviders(params);
  }
}

class GetProvidersParams {
  final int categoryId;
  final FilterwithPrice? filterPrice;
  final bool? location;
  String? search;
  GetProvidersParams({
    required this.categoryId,
    this.filterPrice,
    this.location,
    this.search,
  });
  GetProvidersParams copyWith({
    int? categoryId,
    FilterwithPrice? filterPrice,
    bool? location,
    String? search,
  }) {
    return GetProvidersParams(
      categoryId: categoryId ?? this.categoryId,
      filterPrice: filterPrice ?? this.filterPrice,
      location: location ?? this.location,
      search: search ?? this.search,
    );
  }

  @override
  String toString() {
    return 'GetProvidersParams(categoryId: $categoryId, filterPrice: $filterPrice, location: $location)';
  }

  Map<String, dynamic>? toMap() {
    final Map<String, dynamic> output = {};
    if (filterPrice != null) {
      output.addAll({"rating_filter": filterPrice.toString()});
    }
    if (location != null) {
      output.addAll({"closest_location": location});
    }
    if (search != null && search?.isNotEmpty == true) {
      output.addAll({"search": search});
    }
    return output;
  }

  // implment from json factory
  factory GetProvidersParams.fromJson(Map<String, dynamic> json) {
    return GetProvidersParams(
      categoryId: json["category_id"],
      filterPrice: json["rating_filter"] != null
          ? FilterwithPrice.values
              .firstWhere((e) => e.toString() == json["rating_filter"])
          : null,
      location: json["closest_location"],
      search: json["search"],
    );
  }
}
