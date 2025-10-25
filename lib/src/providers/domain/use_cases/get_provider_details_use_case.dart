import 'package:balacona/core/core.dart';
import 'package:balacona/src/providers/domain/entities/provider_details_entity.dart';
import 'package:balacona/src/providers/domain/repositories/providers_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProviderDetailsUseCase extends IUseCase<ProviderDetailsEntity, int> {
  final ProvidersRepository _providersRepository;
  GetProviderDetailsUseCase(this._providersRepository);
  @override
  DomainServiceType<ProviderDetailsEntity> call(int params) async {
    return await _providersRepository.getProviderDetails(params);
  }
}

@injectable
class GetCenterDetailsUseCase extends IUseCase<ProviderDetailsEntity, int> {
  final ProvidersRepository _providersRepository;
  GetCenterDetailsUseCase(this._providersRepository);
  @override
  DomainServiceType<ProviderDetailsEntity> call(int params) async {
    return await _providersRepository.getCenterDetails(params);
  }
}
