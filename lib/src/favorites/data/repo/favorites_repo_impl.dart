import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/favorites/domain/repo/favorites_repo.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:dartz/dartz.dart';

class FavoritesRepoImpl extends FavoritesRepo {
  final DioHelper _dioHelper = injector();
  FavoritesRepoImpl();
  @override
  DomainServiceType<List<ShopNowProductEntity>> getFavoriteProducts() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "favorites?type=product",
      );
      final data = result["data"] as List;
      final favoriteProducts =
          data.map((e) => ShopNowProductEntity.fromJson(e["item"])).toList();
      return Right(favoriteProducts);
    });
  }

  @override
  DomainServiceType<List<ProviderEntity>> getFavoriteProviders() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "favorites?type=provider",
      );
      final data = result["data"] as List;
      final favoriteProviders =
          data.map((e) => ProviderEntity.fromJson(e["item"])).toList();
      return Right(favoriteProviders);
    });
  }

  @override
  DomainServiceType<List<EventsEntity>> getFavoriteEvents() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "favorites?type=festival",
      );
      final data = result["data"] as List;
      final favoriteEvents =
          data.map((e) => EventsEntity.fromJson(e["item"])).toList();
      return Right(favoriteEvents);
    });
  }

  @override
  DomainServiceType<List<OffersEntity>> getFavoriteOffers() async {
    return await failureCollect(() async {
      final result = await _dioHelper.get(
        url: "favorites?type=offer",
      );
      final data = result["data"] as List;
      final favoriteOffers =
          data.map((e) => OffersEntity.fromJson(e["item"])).toList();
      return Right(favoriteOffers);
    });
  }
}
