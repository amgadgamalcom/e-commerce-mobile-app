import 'package:balacona/core/core.dart';
import 'package:balacona/src/subscription_info/domain/entity/subscription_info_entity.dart';
import 'package:balacona/src/subscription_info/domain/repo/subscription_repo.dart';

class GetSubscriptionInfoUseCase extends IUseCase<SubscriptionInfoEntity, void> {
  final SubscriptionRepo repo;
  GetSubscriptionInfoUseCase(this.repo);
  @override
  DomainServiceType<SubscriptionInfoEntity> call(void params) {
    return repo.getData();
  }
}
