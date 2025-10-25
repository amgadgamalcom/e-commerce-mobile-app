import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProvidersCubit extends Cubit<Async<List<ProviderEntity>>> {
  final GetProvidersUseCase _getProvidersUseCase = injector();
  ProvidersCubit() : super(const Async.initial());
  GetProvidersParams? latestParams;

  Future<void> getAllProviders(GetProvidersParams params) async {
    latestParams = params;
    emit(const Async.loading());
    final res = await _getProvidersUseCase(params);
    res.fold(
      (failure) {
        emit(Async.failure(failure));
      },
      (data) {
        emit(Async.success(data));
      },
    );
  }

  @override
  void emit(Async<List<ProviderEntity>> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
