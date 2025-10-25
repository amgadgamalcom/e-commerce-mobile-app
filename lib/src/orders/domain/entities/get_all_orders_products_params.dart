import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:equatable/equatable.dart';

class GetAllOrdersProductsParams extends Equatable {
  final AllOrdersStatusTypes? type;
  const GetAllOrdersProductsParams({this.type = AllOrdersStatusTypes.all});

  Map<String, dynamic> toJson() {
    switch (type) {
      case AllOrdersStatusTypes.all:
        return {};
      default:
        return {
          "status": type?.toString(),
        };
    }
  }

  GetAllOrdersProductsParams copyWith({
    AllOrdersStatusTypes? type,
  }) {
    return GetAllOrdersProductsParams(
      type: type ?? this.type,
    );
  }

  @override
  List<Object?> get props => [type];
}
