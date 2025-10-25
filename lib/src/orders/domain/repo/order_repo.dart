import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/use_cases/report_order_use_case.dart';
import 'package:balacona/src/orders/domain/use_cases/send_review_product_order_use_case.dart';
import 'package:dartz/dartz.dart';

abstract class OrderRepo {
  DomainServiceType<void> reportOrder(ReportOrderUseCaseParams params);
  DomainServiceType<List<EventOrderDetailsModel>> getEventOrders(
      GetAllOrdersEventsParams params);

  Future<Either<Failure, List<ProductOrderDetailsModel>>> getProductOrders(
      GetAllOrdersProductsParams params);

  Future<Future<Either<Failure, void>>> sendReviewProductOrder(
      SendReviewProductOrderUseCaseParams params);

      Future<Either<Failure, ProductOrderDetailsModel>> getOrderByIdUseCase(int id);
}
