import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/data/repo/order_repo_impl.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/use_cases/send_review_product_order_use_case.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RateProductsCubit extends Cubit<Async> {
  TextEditingController controller = TextEditingController();
  int rate = 0;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  CartItemForOrder item;
  RateProductsCubit(this.item) : super(const Async.initial());
  final SendReviewProductOrderUseCase _sendReviewProductOrderUseCase =
      SendReviewProductOrderUseCase(
    OrderRepoImpl(),
  );
  void setRate(int newVal) {
    rate = newVal;
  }

  void sendRate() async {
    if (formKey.currentState?.validate() == true && item.isRated == false) {
      emit(const Async.loading());
      final results = await _sendReviewProductOrderUseCase(
        SendReviewProductOrderUseCaseParams(
          id: item.id,
          rate: rate,
          review: controller.text,
        ),
      );
      results.fold(
        (failure) {
          emit(Async.failure(failure));
        },
        (_) {
          emit(const Async.successWithoutData());
        },
      );
    }
  }

  @override
  Future<void> close() {
    controller.dispose();
    return super.close();
  }

  @override
  void emit(Async<void> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
