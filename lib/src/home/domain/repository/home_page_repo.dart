import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/domain/entities/home_data_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class HomePageRepo {
  DomainServiceType<HomeDataEntity> getHomeData();
  DomainServiceType<Unit> sendLocation(LatLng params);
}
