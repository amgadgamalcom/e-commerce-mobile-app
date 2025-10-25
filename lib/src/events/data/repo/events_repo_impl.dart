import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/data/models/payment_model.dart';
import 'package:balacona/src/events/domain/entities/event_details_entity.dart';
import 'package:balacona/src/events/domain/repository/events_repo.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: EventsRepo)
class EventsRepoImpl extends EventsRepo {
  final DioHelper _dioHelper;

  EventsRepoImpl(this._dioHelper);
  @override
  DomainServiceType<EventDetailsEntity> getData(int eventID) async {
    return await failureCollect(() async {
      final results = await _dioHelper.get(
        url: "festivals/$eventID",
      );

      return Right(EventDetailsEntity.fromJson(results["data"]["Festival"]));
    });
  }

  @override
  DomainServiceType<String> toggleFavorite(int eventID) async {
    return await failureCollect(() async {
      final results = await _dioHelper.post(
        url: "festivals/$eventID/favorite",
      );
      return Right(results["message"]);
    });
  }

  @override
  DomainServiceType<PaymentModel> bookEvent(int eventID) async {
    return await failureCollect(() async {
      final results = await _dioHelper.post(
        url: "festival-orders/add",
        body: {
          "festival_id": eventID,
        },
      );
      return Right(
          PaymentModel.fromJson(results));
    });
  }
}
