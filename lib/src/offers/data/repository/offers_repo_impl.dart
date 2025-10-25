import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/data/models/payment_model.dart';
import 'package:balacona/src/offers/domain/entities/offer_details_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_package_details_entity.dart';
import 'package:balacona/src/offers/domain/entities/offers_state_entity.dart';
import 'package:balacona/src/offers/domain/repository/offers_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../cart/domain/entity/payment_entity.dart';

@Injectable(as: OffersRepo)
class OffersRepoImpl extends OffersRepo {
  final DioHelper _dioHelper;
  OffersRepoImpl(
    this._dioHelper,
  );
  @override
  DomainServiceType<OffersStateEntity> getStatus() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "auth/profile",
      );
      return Right(OffersStateEntity.fromJson(result["data"]["user"]));
    });
  }

  @override
  DomainServiceType<OfferPackageDetailsEntity> getPackageDetails() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "package",
      );
      return Right(
          OfferPackageDetailsEntity.fromJson(result['data']["Package"]));
    });
  }

  @override
  DomainServiceType<PaymentEntity> subscribeNow() async {
    return await failureCollect(() async {
      final result = await _dioHelper.post(
        url: "package/add-subscription",
      );
      return Right(PaymentModel.fromJson(result));
    });
  }

  @override
  DomainServiceType<OfferDetailsEntity> getOfferDetails(int params) async {
    return await failureCollect(() async {
      await Future.delayed(const Duration(seconds: 2));
      final result = await _dioHelper.get(
        url: "offers/$params",
      );
      return Right(OfferDetailsEntity.fromJson(result["data"]["Offer"]));
    });
  }

  @override
  DomainServiceType<String> toggleFavoriteOffer(int params) async {
    return await failureCollect(() async {
      final results = await _dioHelper.post(url: "offers/$params/favorite");
      return Right(results["message"]);
    });
  }
}
