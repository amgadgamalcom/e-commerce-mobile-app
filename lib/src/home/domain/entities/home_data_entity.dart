import 'package:balacona/src/home/domain/entities/banner_entity.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:equatable/equatable.dart';

class HomeDataEntity extends Equatable {
  const HomeDataEntity({
    required this.banners,
    required this.mainCategories,
    required this.mainProducts,
  });
  final List<BannerEntity> banners;
  final List<MainCategoryEntity> mainCategories;
  final List<ShopNowProductEntity> mainProducts;

  factory HomeDataEntity.fromMap(Map json) {
    return HomeDataEntity(
      banners: (json["banners"] as List? ?? [])
          .map((e) => BannerEntity.fromJson(e))
          .toList(),
      mainCategories: (json["categories"] as List? ?? [])
          .map((e) => MainCategoryEntity.fromJson(e))
          .toList(),
      mainProducts: (json["products"] as List? ?? [])
          .map((e) => ShopNowProductEntity.fromJson(e))
          .toList(),
    );
  }
  @override
  List<Object?> get props => [banners, mainCategories, mainProducts];
}
