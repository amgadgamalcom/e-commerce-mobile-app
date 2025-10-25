import 'package:balacona/core/core.dart';
import 'package:balacona/src/subscription_info/data/repo/subscription_repo_impl.dart';
import 'package:balacona/src/subscription_info/domain/entity/subscription_info_entity.dart';
import 'package:balacona/src/subscription_info/domain/use_case/get_subscription_info_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionInfoCubit extends Cubit<Async<SubscriptionInfoEntity>> {
  SubscriptionInfoCubit() : super(const Async.initial());
  final _getSubscriptionInfoUseCase =
      GetSubscriptionInfoUseCase(SubscriptionRepoImpl());
  void loadData() async {
    emit(const Async.loading());
    final result = await _getSubscriptionInfoUseCase(null);
    result.fold(
      (failure) {
        emit(Async.failure(failure));
      },
      (success) {
        emit(Async.success(success));
      },
    );
  }
}
