import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/data/models/payment_model.dart';
import 'package:balacona/src/cart/domain/entity/cart_entity.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/cart/domain/repo/cart_repo.dart';
import 'package:balacona/src/cart/domain/use_cases/complete_order_use_case.dart';
import 'package:balacona/src/cart/domain/use_cases/update_product_cart_use_case.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CartRepo)
class CartRepoImpl extends CartRepo {
  final DioHelper _dioHelper;
  CartRepoImpl(this._dioHelper);
  @override
  DomainServiceType<CartEntity> getCartData() async {
    return await failureCollect(() async {
      final res = await _dioHelper.get(
        url: "cart/show-cart",
      );
      return Right(CartEntity.fromJson(res["data"]));
    });
  }

  @override
  DomainServiceType<String> deleteProduct(int productID) async {
    return await failureCollect(() async {
      final res = await _dioHelper.delete(
        url: "cart/$productID/delete",
      );
      return Right(res["message"]);
    });
  }

  @override
  DomainServiceType<PaymentEntity> completeOrder(
      CompleteOrderParams params) async {
    return await failureCollect(() async {
      final res = await _dioHelper.post(
        url: "order/add",
        body: params.toJson(),
      );
      return Right(PaymentModel.fromJson(res));
    });
  }

  @override
  DomainServiceType<void> updateProductCart(
      UpdateProductCartParams params) async {
    return await failureCollect(() async {
      await _dioHelper.post(
        url: "cart/${params.cartItemID}/update",
        body: params.toJson(),
      );
      return const Right(null);
    });
  }
}
