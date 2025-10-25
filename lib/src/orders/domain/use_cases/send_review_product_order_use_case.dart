import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:dartz/dartz.dart';

class SendReviewProductOrderUseCase
    extends IUseCase<void, SendReviewProductOrderUseCaseParams> {
  final OrderRepo _orderRepo;
  SendReviewProductOrderUseCase(this._orderRepo);
  @override
  Future<Either<Failure, void>> call(
      SendReviewProductOrderUseCaseParams params) async {
    return await _orderRepo.sendReviewProductOrder(params);
  }
}

class SendReviewProductOrderUseCaseParams {
  final int rate;
  final String review;
  final int id;

  SendReviewProductOrderUseCaseParams({
    required this.rate,
    required this.review,
    required this.id,
  });

  // toJson
  Map<String, dynamic> toJson() => {
        "rate": rate,
        "comment": review,
      };
}
