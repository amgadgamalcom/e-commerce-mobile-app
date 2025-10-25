import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/entities/offer_package_details_entity.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOfferPackageDetailsUseCase extends IUseCase<OfferPackageDetailsEntity, NoParams> {
  final OffersRepo _offersRepo;
  GetOfferPackageDetailsUseCase(this._offersRepo);
  @override
  Future<Either<Failure, OfferPackageDetailsEntity>> call(NoParams params) async{
    return await _offersRepo.getPackageDetails();
  }
}