import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/banner_entity.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:equatable/equatable.dart';

class HomeState extends Equatable {
  final Async<List<BannerEntity>> banners;
  final Async<List<MainCategoryEntity>> mainCategories;
  final Async<List<ShopNowProductEntity>> mainProducts;
  final int currentPage;
  const HomeState({
    this.banners = const Async.initial(),
    this.mainCategories = const Async.initial(),
    this.mainProducts = const Async.initial(),
    this.currentPage = 0,
  });
  HomeState copyWith({
    Async<List<BannerEntity>>? banners,
    Async<List<MainCategoryEntity>>? mainCategories,
    Async<List<ShopNowProductEntity>>? mainProducts,
    int? currentPage,
  }) {
    return HomeState(
      banners: banners ?? this.banners,
      mainCategories: mainCategories ?? this.mainCategories,
      mainProducts: mainProducts ?? this.mainProducts,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [
        banners,
        mainCategories,
        mainProducts,
        currentPage,
      ];
}
