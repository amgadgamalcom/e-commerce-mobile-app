import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/providers/domain/repositories/providers_repository.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProvidersRepository)
class ProvidersRepoImpl extends ProvidersRepository {
  final DioHelper _dioHelper;

  ProvidersRepoImpl(this._dioHelper);
  @override
  DomainServiceType<List<ProviderEntity>> getProviders(
      GetProvidersParams params) async {
    return failureCollect(() async {
      final results = await _dioHelper.get(
        url: "home-page/categories/${params.categoryId}/providers",
        queryParameters: params.toMap(),
      );
      final data = results["data"]["Providers"] as List;
      return Right(data.map((e) => ProviderEntity.fromJson(e)).toList());
    });
  }

  @override
  DomainServiceType<ProviderDetailsEntity> getProviderDetails(int providerID) {
    return failureCollect(() async {
      final results = await _dioHelper.get(
        url: "home-page/providers/$providerID",
      );
      final data = results["data"]["Provider"] as Map<String, dynamic>;
      return Right(ProviderDetailsEntity.fromJson(data));
    });
  }

  @override
  DomainServiceType<ProviderDetailsEntity> getCenterDetails(int centerID) {
    return failureCollect(() async {
      final results = await _dioHelper.get(
        url: "festivals/$centerID/provider-profile",
      );
      final data = results["data"]["FestivalProvider"] as Map<String, dynamic>;
      return Right(ProviderDetailsEntity.fromJson(data));
    });
  }

  @override
  DomainServiceType<Unit> toggleFavorite(int providerID) async {
    return failureCollect(() async {
      await _dioHelper.post(
        url: "home-page/providers/$providerID/favorite",
      );
      return const Right(unit);
    });
  }

  @override
  DomainServiceType<Unit> shareProvider(int providerID) async {
    return failureCollect(() async {
      await _dioHelper.post(
        url: "home-page/providers/$providerID/share",
      );
      return const Right(unit);
    });
  }
}
