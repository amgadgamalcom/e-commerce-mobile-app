import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';

abstract class FavoritesRepo {
  DomainServiceType<List<ShopNowProductEntity>> getFavoriteProducts();
  DomainServiceType<List<ProviderEntity>> getFavoriteProviders();
  DomainServiceType<List<EventsEntity>> getFavoriteEvents();
  DomainServiceType<List<OffersEntity>> getFavoriteOffers();
}