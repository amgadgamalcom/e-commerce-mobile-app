import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendRateUseCase extends IUseCase<Unit, RateParams> {
  final CommonRepository repository;
  SendRateUseCase(this.repository);
  @override
  Future<Either<Failure, Unit>> call(RateParams params) async {
    return repository.sendRate(params);
  }
}

class RateParams {
  final RateParamsEnum type;
  final int rate;
  final String review;
  final int? id;
  RateParams({
    required this.type,
    required this.rate,
    required this.review,
    this.id,
  });
  Map<String, dynamic> toJson() {
    return {
      'rate': rate,
      'comment': review,
    };
  }
}

enum RateParamsEnum {
  user,
  orderEvent,
  orderProduct,
  app;
}
