import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/events_entity.dart';
import 'package:balacona/src/favorites/data/repo/favorites_repo_impl.dart';
import 'package:balacona/src/favorites/domain/use_cases/get_favorites_use_case.dart';
import 'package:balacona/src/favorites/presentation/favorites_state.dart';
import 'package:balacona/src/home/domain/entities/provider_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState());
  final GetFavoriteProductsUseCase _getFavoriteProductsUseCase =
      GetFavoriteProductsUseCase(
    FavoritesRepoImpl(),
  );
  final GetFavoriteProvidersUseCase _getFavoriteProvidersUseCase =
      GetFavoriteProvidersUseCase(
    FavoritesRepoImpl(),
  );
  final GetFavoriteEventsUseCase _getFavoriteEventsUseCase =
      GetFavoriteEventsUseCase(
    FavoritesRepoImpl(),
  );
  final GetFavoriteOffersUseCase _getFavoriteOffersUseCase =
      GetFavoriteOffersUseCase(
    FavoritesRepoImpl(),
  );
  Future<void> loadAll() async {
    loadFavoriteProducts();
    loadFavoriteProviders();
    loadFavoriteEvents();
    loadFavoriteOffers();
  }

  Future<void> loadFavoriteProducts() async {
    emit(state.copyWith(favoriteProducts: const Async.loading()));
    final results = await _getFavoriteProductsUseCase(null);
    results.fold((failure) {
      emit(state.copyWith(favoriteProducts: Async.failure(failure)));
    }, (success) {
      emit(state.copyWith(favoriteProducts: Async.success(success)));
    });
  }

  Future<void> loadFavoriteProviders() async {
    emit(state.copyWith(favoriteProviders: const Async.loading()));
    final results = await _getFavoriteProvidersUseCase(null);
    results.fold((failure) {
      emit(state.copyWith(favoriteProviders: Async.failure(failure)));
    }, (success) {
      emit(state.copyWith(favoriteProviders: Async.success(success)));
    });
  }

  Future<void> loadFavoriteEvents() async {
    emit(state.copyWith(favoriteEvents: const Async.loading()));
    final results = await _getFavoriteEventsUseCase(null);
    results.fold((failure) {
      emit(state.copyWith(favoriteEvents: Async.failure(failure)));
    }, (success) {
      emit(state.copyWith(favoriteEvents: Async.success(success)));
    });
  }

  Future<void> loadFavoriteOffers() async {
    emit(state.copyWith(favoriteOffers: const Async.loading()));
    final results = await _getFavoriteOffersUseCase(null);
    results.fold((failure) {
      emit(state.copyWith(favoriteOffers: Async.failure(failure)));
    }, (success) {
      emit(state.copyWith(favoriteOffers: Async.success(success)));
    });
  }

  void deleteProduct(ShopNowProductEntity product) {
    final oldArray = state.favoriteProducts.data!;
    emit(state.copyWith(
      favoriteProducts: const Async.loading(),
    ));
    emit(state.copyWith(
      favoriteProducts: Async.success(
        oldArray..remove(product),
      ),
    ));
  }

  void deleteProvider(ProviderEntity provider) {
    final oldArray = state.favoriteProviders.data!;
    emit(state.copyWith(
      favoriteProviders: const Async.loading(),
    ));
    emit(state.copyWith(
      favoriteProviders: Async.success(
        oldArray..remove(provider),
      ),
    ));
  }

  void deleteEvent(EventsEntity event) {
    final oldArray = state.favoriteEvents.data!;
    emit(state.copyWith(
      favoriteEvents: const Async.loading(),
    ));
    emit(state.copyWith(
      favoriteEvents: Async.success(
        oldArray..remove(event),
      ),
    ));
  }

  void deleteOffer(OffersEntity offer) {
    final oldArray = state.favoriteOffers.data!;
    emit(state.copyWith(
      favoriteOffers: const Async.loading(),
    ));
    emit(state.copyWith(
      favoriteOffers: Async.success(
        oldArray..remove(offer),
      ),
    ));
  }

  @override
  void emit(FavoritesState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
