import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:equatable/equatable.dart';

class FavoritesState extends Equatable {
  final Async<List<ShopNowProductEntity>> favoriteProducts;
  final Async<List<ProviderEntity>> favoriteProviders;
  final Async<List<EventsEntity>> favoriteEvents;
  final Async<List<OffersEntity>> favoriteOffers;
  const FavoritesState({
    this.favoriteProducts = const Async.loading(),
    this.favoriteProviders = const Async.loading(),
    this.favoriteEvents = const Async.loading(),
    this.favoriteOffers = const Async.loading(),
  });
  FavoritesState copyWith({
    Async<List<ShopNowProductEntity>>? favoriteProducts,
    Async<List<ProviderEntity>>? favoriteProviders,
    Async<List<EventsEntity>>? favoriteEvents,
    Async<List<OffersEntity>>? favoriteOffers,
  }) {
    return FavoritesState(
      favoriteProducts: favoriteProducts ?? this.favoriteProducts,
      favoriteProviders: favoriteProviders ?? this.favoriteProviders,
      favoriteEvents: favoriteEvents ?? this.favoriteEvents,
      favoriteOffers: favoriteOffers ?? this.favoriteOffers,
    );
  }

  @override
  List<Object?> get props => [
        favoriteProducts,
        favoriteProviders,
        favoriteEvents,
        favoriteOffers,
      ];
}
