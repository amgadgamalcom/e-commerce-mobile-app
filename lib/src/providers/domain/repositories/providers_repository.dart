import 'package:balacona/core/core.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:dartz/dartz.dart';

import '../../../home/domain/entities/provider_entity.dart';

abstract class ProvidersRepository {
  DomainServiceType<List<ProviderEntity>> getProviders(
      GetProvidersParams params);
  DomainServiceType<ProviderDetailsEntity> getProviderDetails(int providerID);
  DomainServiceType<ProviderDetailsEntity> getCenterDetails(int centerID);
  DomainServiceType<Unit> toggleFavorite(int providerID);
  DomainServiceType<Unit> shareProvider(int providerID);
}
