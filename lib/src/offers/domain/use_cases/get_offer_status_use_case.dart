import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/entities/offers_state_entity.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOfferStatusUseCase extends IUseCase<OffersStateEntity, NoParams> {
  final OffersRepo _offersRepo;
  GetOfferStatusUseCase(this._offersRepo);
  @override
  Future<Either<Failure, OffersStateEntity>> call(NoParams params) async {
    return await _offersRepo.getStatus();
  }
}
