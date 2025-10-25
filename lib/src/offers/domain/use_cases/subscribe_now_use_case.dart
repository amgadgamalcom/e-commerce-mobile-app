import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../cart/domain/entity/payment_entity.dart';

@injectable
class SubscribeNowUseCase extends IUseCase<PaymentEntity, NoParams> {
  final OffersRepo _offersRepo;

  SubscribeNowUseCase(this._offersRepo);
  @override
  Future<Either<Failure, PaymentEntity>> call(NoParams params) async {
    return await _offersRepo.subscribeNow();
  }
}
