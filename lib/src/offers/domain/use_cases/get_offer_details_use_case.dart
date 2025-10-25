import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/entities/offer_details_entity.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOfferDetailsUseCase extends IUseCase<OfferDetailsEntity, int> {
  final OffersRepo _repo;
  GetOfferDetailsUseCase(this._repo);

  @override
  Future<Either<Failure, OfferDetailsEntity>> call(int params) async {
    return await _repo.getOfferDetails(params);
  }
}
