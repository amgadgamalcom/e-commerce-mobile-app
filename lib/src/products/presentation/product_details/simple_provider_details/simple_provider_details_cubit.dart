import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/use_cases/get_system_provider_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleProviderDetailsCubit extends Cubit<Async<SystemStore>> {
  SimpleProviderDetailsCubit() : super(const Async<SystemStore>.initial());
  final GetSystemProviderUseCase _getSystemProviderUseCase = injector();

  Future<void> getSystemProvider() async {
    emit(const Async<SystemStore>.loading());
    final result = await _getSystemProviderUseCase(NoParams());
    result.fold(
      (failure) => emit(Async<SystemStore>.failure(failure)),
      (providerEntity) => emit(Async<SystemStore>.success(providerEntity)),
    );
  }

  @override
  void emit(Async<SystemStore> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
