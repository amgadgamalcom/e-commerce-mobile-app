import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:balacona/src/orders/domain/use_cases/report_order_use_case.dart';
import 'package:balacona/src/orders/domain/use_cases/send_review_product_order_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';


@LazySingleton(as: OrderRepo)
class OrderRepoImpl extends OrderRepo {
  final DioHelper _dioHelper = injector();

  @override
  DomainServiceType<void> reportOrder(ReportOrderUseCaseParams params) async {
    return await failureCollect(() async {
      await _dioHelper.post(
        url: "order/${params.orderId}/add-report",
        body: params.toJson(),
      );
      return const Right(null);
    });
  }

  @override
  DomainServiceType<List<EventOrderDetailsModel>> getEventOrders(
      GetAllOrdersEventsParams params) async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "festival-orders/get-orders",
        queryParameters: params.toJson(),
      );
      final data = await compute<List<dynamic>, List<EventOrderDetailsModel>>(
        parseEventOrderDetails,
        results["data"],
      );
      return Right(data);
    });
  }

  @override
  Future<Either<Failure, List<ProductOrderDetailsModel>>> getProductOrders(
      GetAllOrdersProductsParams params) async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "order/get-orders",
        queryParameters: params.toJson(),
      );
      final data = await compute<List<dynamic>, List<ProductOrderDetailsModel>>(
        parseProductOrderDetails,
        results["data"],
      );
      return Right(data);
    });
  }

  @override
  Future<Future<Either<Failure, void>>> sendReviewProductOrder(
      SendReviewProductOrderUseCaseParams params) async {
    return failureCollect(
      () async {
        await _dioHelper.post(
          url: "products/${params.id}/add-comment",
          body: params.toJson(),
        );
        return const Right(null);
      },
    );
  }

  @override
  Future<Either<Failure, ProductOrderDetailsModel>> getOrderByIdUseCase(int id) {
    return failureCollect(
      ()async{
       final result = await _dioHelper.get(url: "order/$id");
       return right( ProductOrderDetailsModel.fromJson(result['data']['Order']));
      }
    );
  }
}

List<EventOrderDetailsModel> parseEventOrderDetails(List<dynamic> rawList) {
  return rawList
      .map((e) => EventOrderDetailsModel.fromJson(e as Map<String, dynamic>))
      .toList();
}

List<ProductOrderDetailsModel> parseProductOrderDetails(List<dynamic> rawList) {
  return rawList
      .map((e) => ProductOrderDetailsModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
