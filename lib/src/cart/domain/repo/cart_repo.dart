import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/entity/cart_entity.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/cart/domain/use_cases/complete_order_use_case.dart';
import 'package:balacona/src/cart/domain/use_cases/update_product_cart_use_case.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';

abstract class CartRepo {
  DomainServiceType<CartEntity> getCartData();
  DomainServiceType<String> deleteProduct(int productID);
  DomainServiceType<PaymentEntity> completeOrder(
      CompleteOrderParams params);
  DomainServiceType<void> updateProductCart(UpdateProductCartParams params);
}