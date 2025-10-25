import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductDetailsUseCase extends IUseCase<ProductDetailsEntity, int> {
  final ProductRepo _productRepository;

  GetProductDetailsUseCase(this._productRepository);

  @override
  Future<Either<Failure, ProductDetailsEntity>> call(int productID) async {
    return await _productRepository.getProductDetails(productID);
  }
}
