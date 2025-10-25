import 'package:balacona/core/core.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as location_package;

class LocationNameText extends StatefulWidget {
  const LocationNameText({super.key});

  @override
  State<LocationNameText> createState() => _LocationNameTextState();
}

class _LocationNameTextState extends State<LocationNameText> {
  String locationName = "";
  LatLng? coordinates;
  location_package.Location? location = location_package.Location();
  bool requestedBefore = false;
  @override
  void initState() {
    getLocationAndAddress();
    super.initState();
  }

  void mySetState(void Function() function) {
    if (context.mounted) {
      setState(function);
    }
  }

  Future<void> getLocationAndAddress() async {
    bool? serviceEnabled = await location?.serviceEnabled();
    if (serviceEnabled == false) {
      if (requestedBefore == false) {
        serviceEnabled = await location?.requestService();
        mySetState(() {
          requestedBefore = true;
        });
        getLocationAndAddress();
        return;
      }
      if (serviceEnabled == false) {
        mySetState(() {
          coordinates = null;
          locationName = appLocalizer.pleaseEnableLocation;
        });
        return;
      }
    }

    location_package.PermissionStatus? permissionGranted =
        await location?.hasPermission();
    if (permissionGranted == location_package.PermissionStatus.denied) {
      permissionGranted = await location?.requestPermission();
      if (permissionGranted != location_package.PermissionStatus.granted) {
        mySetState(() {
          coordinates = null;
          locationName = appLocalizer.pleaseEnableLocation;
        });
        return;
      }
    }

    final locationData = await location?.getLocation();
    onLocationSuccess(locationData!);
    try {
      final locale = WidgetsBinding.instance.platformDispatcher.locale;
      await setLocaleIdentifier('${locale.languageCode}_${locale.countryCode}');
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );

      final Placemark place = placemarks.first;
      mySetState(() {
        locationName =
            '${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}';
      });
    } catch (e) {
      mySetState(() => locationName = appLocalizer.addressLocationFailed);
    }
  }

  void onLocationSuccess(location_package.LocationData data) {
    mySetState(() {
      coordinates = LatLng(data.latitude ?? 0, data.longitude ?? 0);
    });
    context.read<HomeCubit>().sendLocation(coordinates!);
  }

  @override
  void dispose() {
    location = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: TextButton(
        onPressed: () {
          // if (requestedBefore) {
          setState(() {
            requestedBefore = false;
            locationName = "";
            getLocationAndAddress();
          });
          // }
        },
        child: Text(
          locationName.isNotEmpty ? locationName : appLocalizer.gettingLocation,
          style: TextStyles.regular14.copyWith(
            color: AppColors.textInverted,
          ),
        ),
      ),
    );
  }
}
