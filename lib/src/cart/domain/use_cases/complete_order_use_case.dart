import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/cart/domain/repo/cart_repo.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:injectable/injectable.dart';

@injectable
class CompleteOrderUseCase
    extends IUseCase<PaymentEntity, CompleteOrderParams> {
  final CartRepo _repo;
  CompleteOrderUseCase(this._repo);

  @override
  DomainServiceType<PaymentEntity> call(
      CompleteOrderParams params) async {
    return await _repo.completeOrder(params);
  }
}

class CompleteOrderParams {
  final String deliveryType, address;
  final LatLng latlng;

  CompleteOrderParams({
    required this.deliveryType,
    required this.address,
    required this.latlng,
  });

  Map<String, dynamic> toJson() {
    return {
      'delivery_type': deliveryType,
      'address': address,
      'lat': latlng.latitude,
      'lng': latlng.longitude,
    };
  }
}
