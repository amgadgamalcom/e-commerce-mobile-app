import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/home_data_entity.dart';
import 'package:balacona/src/home/domain/repository/home_page_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomePageRepo)
class HomeRepoImpl extends HomePageRepo {
  final DioHelper _dioHelper;
  HomeRepoImpl(this._dioHelper);
  @override
  DomainServiceType<HomeDataEntity> getHomeData() async {
    return await failureCollect(
      () async {
        final response = await _dioHelper.get(url: 'home-page/home');
        final data = HomeDataEntity.fromMap(response["data"]);
        return Right(data);
      },
    );
  }

  @override
  DomainServiceType<Unit> sendLocation(LatLng params) async {
    return await failureCollect(
      () async {
        await _dioHelper.post(
          url: 'home-page/active-location',
          body: params.toMap(),
        );
        return const Right(unit);
      },
    );
  }
}

extension ConveringLatLng on LatLng {
  Map<String, dynamic> toMap() {
    return {"lat": latitude, "lng": longitude};
  }
}
