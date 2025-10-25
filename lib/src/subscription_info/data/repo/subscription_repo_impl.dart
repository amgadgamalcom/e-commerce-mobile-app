import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/subscription_info/domain/entity/subscription_info_entity.dart';
import 'package:balacona/src/subscription_info/domain/repo/subscription_repo.dart';
import 'package:dartz/dartz.dart';

class SubscriptionRepoImpl extends SubscriptionRepo {
  final DioHelper _dioHelper = injector();
  @override
  DomainServiceType<SubscriptionInfoEntity> getData() async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "package/my-subscription",
      );
      return Right(SubscriptionInfoEntity.fromJson(results["data"]));
    });
  }
}
