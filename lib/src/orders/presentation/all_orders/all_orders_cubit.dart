import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/data/repo/order_repo_impl.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:balacona/src/orders/domain/use_cases/get_event_orders_use_case.dart';
import 'package:balacona/src/orders/domain/use_cases/get_product_orders_use_case.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllOrdersCubit extends Cubit<AllOrdersState> {
  AllOrdersCubit() : super(const AllOrdersState());
  final _getEventOrdersUseCase = GetEventOrdersUseCase(OrderRepoImpl());
  final _getProductOrdersUseCase = GetProductOrdersUseCase(OrderRepoImpl());
  void loadAllData() {
    loadProductOrders();
    loadEventOrders();
  }

  Future<void> loadProductOrders() async {
    emit(state.copyWith(productOrders: const Async.loading()));
    final results = await _getProductOrdersUseCase(state.productsParams);
    results.fold((failure) {
      emit(state.copyWith(productOrders: Async.failure(failure)));
    }, (data) {
      emit(state.copyWith(productOrders: Async.success(data)));
    });
  }

  void loadEventOrders() async {
    emit(state.copyWith(eventOrders: const Async.loading()));
    final results = await _getEventOrdersUseCase(state.eventsParams);
    results.fold((failure) {
      emit(state.copyWith(eventOrders: Async.failure(failure)));
    }, (data) {
      emit(state.copyWith(eventOrders: Async.success(data)));
    });
  }

  void setNewProductsParams(GetAllOrdersProductsParams params) {
    emit(state.copyWith(productsParams: params));
    loadProductOrders();
  }

  void setNewEventsParams(GetAllOrdersEventsParams params) {
    emit(state.copyWith(eventsParams: params));
    loadEventOrders();
  }

  void setMode(OrdersMode mode) {
    emit(state.copyWith(mode: mode));
  }

  @override
  void emit(AllOrdersState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
