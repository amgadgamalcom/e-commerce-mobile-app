import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/data/repo/order_repo_impl.dart';
import 'package:balacona/src/orders/domain/use_cases/report_order_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportDialogCubit extends Cubit<Async> {
  ReportDialogCubit() : super(const Async.initial());
  final ReportOrderUseCase _reportOrderUseCase = ReportOrderUseCase(
    OrderRepoImpl(),
  );

  Future<void> sendReport(ReportOrderUseCaseParams params) async {
    emit(const Async.loading());
    final result = await _reportOrderUseCase(params);
    result.fold(
      (f) {
        emit(Async.failure(f));
      },
      (_) {
        emit(const Async.successWithoutData());
      },
    );
  }

  @override
  void emit(Async state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
