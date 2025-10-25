import 'package:balacona/core/core.dart';
import 'package:balacona/src/offers/domain/entities/offer_details_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_package_details_entity.dart';
import 'package:balacona/src/offers/domain/entities/offers_state_entity.dart';

import '../../../cart/domain/entity/payment_entity.dart';

abstract class OffersRepo {
  DomainServiceType<OffersStateEntity> getStatus();
  DomainServiceType<OfferPackageDetailsEntity> getPackageDetails();
  DomainServiceType<PaymentEntity> subscribeNow();
  DomainServiceType<OfferDetailsEntity> getOfferDetails(int params);
  DomainServiceType<String> toggleFavoriteOffer(int params);
  
}
