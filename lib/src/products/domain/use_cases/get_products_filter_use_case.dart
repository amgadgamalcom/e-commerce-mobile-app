import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductsFilterUseCase
    extends IUseCase<ProductFilterDataEntity, NoParams> {
  final ProductRepo _productRepo;
  GetProductsFilterUseCase(this._productRepo);
  @override
  Future<Either<Failure, ProductFilterDataEntity>> call(NoParams params) async {
    return await _productRepo.getProductsFilter();
  }
}
