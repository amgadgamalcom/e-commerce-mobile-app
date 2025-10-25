import 'package:balacona/core/core.dart';
import 'package:balacona/src/subscription_info/domain/entity/subscription_info_entity.dart';

abstract class SubscriptionRepo {
  DomainServiceType<SubscriptionInfoEntity> getData();
}