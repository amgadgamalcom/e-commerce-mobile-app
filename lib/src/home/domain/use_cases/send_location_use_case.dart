import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/repository/home_page_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class SendLocationUseCase extends IUseCase<Unit, LatLng> {
  final HomePageRepo _repository;
  SendLocationUseCase({required HomePageRepo repository})
      : _repository = repository;
  @override
  Future<Either<Failure, Unit>> call(LatLng params) async {
    return _repository.sendLocation(params);
  }
}
