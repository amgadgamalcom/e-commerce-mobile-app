import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ToggleFavoriteUseCase extends IUseCase<String, int> {
  final ProductRepo _repo;
  ToggleFavoriteUseCase(
    this._repo,
  );
  @override
  Future<Either<Failure, String>> call(int params) async {
    return await _repo.toggleFavorite(params);
  }
}
