import 'package:balacona/core/core.dart';
import 'package:balacona/src/providers/domain/repositories/providers_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ToggleProviderFavoriteUseCase extends IUseCase<Unit, int> {
  final ProvidersRepository _providersRepository;
  ToggleProviderFavoriteUseCase(this._providersRepository);
  @override
  DomainServiceType<Unit> call(int params) async {
    return await _providersRepository.toggleFavorite(params);
  }
}
