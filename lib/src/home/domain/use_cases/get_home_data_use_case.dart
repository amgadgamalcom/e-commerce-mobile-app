import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/home_data_entity.dart';
import 'package:balacona/src/home/domain/repository/home_page_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetHomeDataUseCase extends IUseCase<HomeDataEntity, Null> {
  final HomePageRepo _repository;

  GetHomeDataUseCase({required HomePageRepo repository})
      : _repository = repository;
  @override
  Future<Either<Failure, HomeDataEntity>> call(void params) async {
    return _repository.getHomeData();
  }
}
