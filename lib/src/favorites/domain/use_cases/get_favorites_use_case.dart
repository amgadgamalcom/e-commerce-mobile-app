import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/favorites/domain/repo/favorites_repo.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:dartz/dartz.dart';

class GetFavoriteProductsUseCase
    extends IUseCase<List<ShopNowProductEntity>, void> {
  final FavoritesRepo _repo;
  GetFavoriteProductsUseCase(this._repo);

  @override
  Future<Either<Failure, List<ShopNowProductEntity>>> call(void params) async {
    return await _repo.getFavoriteProducts();
  }
}

class GetFavoriteProvidersUseCase extends IUseCase<List<ProviderEntity>, void> {
  final FavoritesRepo _repo;
  GetFavoriteProvidersUseCase(this._repo);

  @override
  Future<Either<Failure, List<ProviderEntity>>> call(void params) async {
    return await _repo.getFavoriteProviders();
  }
}

class GetFavoriteEventsUseCase extends IUseCase<List<EventsEntity>, void> {
  final FavoritesRepo _repo;
  GetFavoriteEventsUseCase(this._repo);

  @override
  Future<Either<Failure, List<EventsEntity>>> call(void params) async {
    return await _repo.getFavoriteEvents();
  }
}

class GetFavoriteOffersUseCase extends IUseCase<List<OffersEntity>, void> {
  final FavoritesRepo _repo;
  GetFavoriteOffersUseCase(this._repo);

  @override
  Future<Either<Failure, List<OffersEntity>>> call(void params) async {
    return await _repo.getFavoriteOffers();
  }
}
