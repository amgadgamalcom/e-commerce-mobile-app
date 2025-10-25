part of '../cart_proceed_page.dart';

class GoogleMapsWidget extends StatefulWidget {
  static const LatLng initalLatLng = LatLng(23.8859, 45.0792);
  final CartCubit cubit;
  const GoogleMapsWidget({
    super.key,
    required this.cubit,
  });

  @override
  State<GoogleMapsWidget> createState() => _GoogleMapsWidgetState();
}

class _GoogleMapsWidgetState extends State<GoogleMapsWidget> {
  GoogleMapController? _mapController;
  location_package.Location? location = location_package.Location();
  Set<Marker> _markers = {};
  @override
  void initState() {
    // getLocationAndAddress();
    super.initState();
    context
        .read<CartCubit>()
        .setSelectedLocation(const SelectedLocationEntity());
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () async {
        final result = await AppRouter.push(
          const MapsMainPage(),
        );
        if (result != null) {
          final data = result as MapAddressEntity;
          onLocationSuccess(LatLng(data.lat, data.long));
        } else {}
      },
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: GoogleMapsWidget.initalLatLng,
                  zoom: 4,
                ),
                markers: _markers,
                zoomControlsEnabled: false,
                onTap: (e) => onLocationSuccess(e),
                mapType: MapType.terrain,
                onMapCreated: (controller) {
                  _mapController = controller;
                },
              ),
            ),
          ),
          PositionedDirectional(
            start: 20,
            top: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Iconsax.search_normal_1_copy,
                    size: 12,
                    color: AppColors.text4,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    appLocalizer.searchOnMap,
                    style: TextStyles.medium12.copyWith(
                      color: AppColors.text4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getLocationAndAddress() async {
    bool? serviceEnabled = await location?.serviceEnabled();
    if (serviceEnabled == false) {
      serviceEnabled = await location?.requestService();
      await Future.delayed(const Duration(seconds: 1));
      if (serviceEnabled == true) {
        getLocationAndAddress();
      }
      return;
    }

    location_package.PermissionStatus? permissionGranted =
        await location?.hasPermission();
    if (permissionGranted == location_package.PermissionStatus.denied) {
      permissionGranted = await location?.requestPermission();
      if (permissionGranted != location_package.PermissionStatus.granted) {
        getLocationAndAddress();
        return;
      }
    }

    final locationData = await location?.getLocation();
    await onLocationSuccess(
      LatLng(locationData!.latitude!, locationData.longitude!),
    );
  }

  Future<void> onLocationSuccess(LatLng latlng) async {
    try {
      // final locale = WidgetsBinding.instance.platformDispatcher.locale;
      // await setLocaleIdentifier('${locale.languageCode}_${locale.countryCode}');
      // final List<Placemark> placemarks = await placemarkFromCoordinates(
      //   latlng.latitude,
      //   latlng.longitude,
      // );
      // final Placemark place = placemarks.first;
      // widget.cubit.setSelectedLocation(
      //   widget.cubit.state.selectedLocation.copyWith(),
      // );
    } catch (e) {
      log("reverse geocoding error: $e");
    }

    await _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: latlng,
          zoom: 16,
        ),
      ),
    );
    final icon = await createAnimatedMarker(
      ringColor: AppColors.primary,
      outerRingColor: AppColors.primary200,
    );

    final marker = Marker(
      markerId: const MarkerId("marker"),
      position: latlng,
      icon: icon,
    );
    widget.cubit.setSelectedLocation(
      widget.cubit.state.selectedLocation.copyWith(
        latlng: latlng,
      ),
    );

    setState(() {
      _markers = {marker};
    });
  }
}

Future<BitmapDescriptor> createAnimatedMarker({
  double size = 200,
  Color centerColor = Colors.white,
  required Color ringColor,
  required Color outerRingColor,
  double ringStroke = 35,
  double outerRingStroke = 60,
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final paint = Paint()..isAntiAlias = true;

  final center = Offset(size / 2, size / 2);

  paint
    ..style = PaintingStyle.stroke
    ..color = outerRingColor.withAlpha(200)
    ..strokeWidth = outerRingStroke;
  canvas.drawCircle(center, size / 2 - outerRingStroke / 2, paint);

  paint
    ..color = ringColor
    ..strokeWidth = ringStroke;
  canvas.drawCircle(center, size / 2 - outerRingStroke - ringStroke / 2, paint);

  paint
    ..style = PaintingStyle.fill
    ..color = centerColor;
  canvas.drawCircle(center, 15, paint);

  final picture = recorder.endRecording();
  final img = await picture.toImage(size.toInt(), size.toInt());
  final data = await img.toByteData(format: ui.ImageByteFormat.png);

  return BitmapDescriptor.bytes(
    data!.buffer.asUint8List(),
    imagePixelRatio: 5,
  );
}
