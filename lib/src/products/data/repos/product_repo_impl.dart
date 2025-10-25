import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:balacona/src/products/domain/use_cases/add_to_card_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductRepo)
class ProductRepoImpl implements ProductRepo {
  final DioHelper _dioHelper;

  ProductRepoImpl(this._dioHelper);

  @override
  DomainServiceType<ProductDetailsEntity> getProductDetails(
      int productID) async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "products/$productID",
      );
      final data = results["data"]["Product"] as Map<String, dynamic>;
      return Right(ProductDetailsEntity.fromJson(data));
    });
  }

  @override
  DomainServiceType<String> toggleFavorite(int productID) async {
    return await failureCollect(() async {
      final results = await _dioHelper.post(
        url: "/products/$productID/favorite",
      );
      return Right(results["message"]);
    });
  }

  @override
  DomainServiceType<String> addToCart(AddToCartParams params) async {
    return await failureCollect(() async {
      final results = await _dioHelper.post(
        url: "cart/add",
        body: params.toJson(),
      );
      return Right(results["message"]);
    });
  }

  @override
  DomainServiceType<ProductFilterDataEntity> getProductsFilter() async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "products/categories",
      );
      return Right(ProductFilterDataEntity.fromJson(results["data"]));
    });
  }

  @override
  DomainServiceType<SystemStore> getSystemProvider() async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "products/store-profile",
      );
      return Right(SystemStore.fromJson(results["data"]["Store"]));
    });
  }
}
