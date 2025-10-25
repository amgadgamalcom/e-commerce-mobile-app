import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';

class ToggleFavoriteOfferUseCase extends IUseCase<String, int>{
  final OffersRepo _repo;
  ToggleFavoriteOfferUseCase(this._repo);
  @override
  DomainServiceType<String> call(int params) async {
    return await _repo.toggleFavoriteOffer(params);
  }
}