import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_cubit.dart';
import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';

class AllProductsCubit extends PaginatedCubit<ShopNowProductEntity> {
  AllProductsCubit()
      : super(
          endpoint: "products",
          fromJson: (json) => ShopNowProductEntity.fromJson(json),
        );
}
