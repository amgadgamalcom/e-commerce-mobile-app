import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:balacona/src/products/domain/use_cases/get_products_filter_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductFilterDataCubit extends Cubit<Async<ProductFilterDataEntity>> {
  final GetProductsFilterUseCase _getProductsFilterUseCase = injector();
  ProductFilterDataCubit() : super(const Async.initial());

  void getData() async {
    emit(const Async.loading());
    final results = await _getProductsFilterUseCase(NoParams());
    results.fold(
      (l) => emit(Async.failure(l)),
      (response) => emit(
        Async.success(response),
      ),
    );
  }

  @override
  void emit(Async<ProductFilterDataEntity> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
