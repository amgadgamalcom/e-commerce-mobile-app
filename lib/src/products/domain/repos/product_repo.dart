import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:balacona/src/products/domain/use_cases/add_to_card_use_case.dart';

abstract class ProductRepo {
  DomainServiceType<ProductDetailsEntity> getProductDetails(int productID);
  DomainServiceType<String> toggleFavorite(int productID);
  DomainServiceType<String> addToCart(AddToCartParams params);
  DomainServiceType<ProductFilterDataEntity> getProductsFilter();
  DomainServiceType<SystemStore> getSystemProvider();
}
