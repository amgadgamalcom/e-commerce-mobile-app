import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSystemProviderUseCase extends IUseCase<SystemStore, NoParams> {
  final ProductRepo _repo;
  GetSystemProviderUseCase(this._repo);

  @override
  Future<Either<Failure, SystemStore>> call(NoParams params) async {
    return await _repo.getSystemProvider();
  }
}
