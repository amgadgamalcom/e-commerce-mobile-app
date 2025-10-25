import 'dart:async';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/src/cart/presentation/cart_proceed_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../core/core.dart';
import '../domain/models/address_entity.dart';
import '../domain/use_cases/google_maps_api/get_location_address_use_case.dart';
import 'maps_main_cubit.dart';
import 'maps_main_state.dart';
import 'widgets/main_page_app_bar.dart';
part 'widgets/only_preview_widgets.dart';
part "widgets/selectable_map_widgets.dart";

const CameraPosition _kInitialPosition = CameraPosition(
  target: LatLng(23.8859, 45.0792),
  zoom: 4,
);

class MapsMainPage extends StatelessWidget {
  const MapsMainPage({
    super.key,
    this.initialMapAddress,
    this.onlyPreviewAddress = false,
  });
  final MapAddressEntity? initialMapAddress;
  final bool onlyPreviewAddress;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MapsMainCubit(),
      child: _MapsMainPageBody(
        onlyPreviewAddress: onlyPreviewAddress,
        initialMapAddress: initialMapAddress,
      ),
    );
  }
}

class _MapsMainPageBody extends StatefulWidget {
  const _MapsMainPageBody({
    this.initialMapAddress,
    this.onlyPreviewAddress = false,
  });
  final MapAddressEntity? initialMapAddress;
  final bool onlyPreviewAddress;

  @override
  State<StatefulWidget> createState() => _MapsMainPageBodyState();
}

class _MapsMainPageBodyState extends State<_MapsMainPageBody> {
  late GoogleMapController _mapController;
  bool _isMapCreated = false;

  final Set<Marker> _mapMarkers = {};
  final Uuid _uuidObj = const Uuid();

  bool get isOnlyForPreview {
    return widget.onlyPreviewAddress && _isMapCreated;
  }

  @override
  void initState() {
    super.initState();
    SystemChannels.textInput.invokeMethod('TextInput.hide');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MapsMainCubit, MapsMainState>(
      listenWhen: (previous, current) =>
          previous.locationState != current.locationState,
      listener: (context, state) async {
        if (state.locationState.isSuccess) {
          final latlng = state.locationState.data?.getAsaLtLng;
          if (latlng != null) {
            await _setCurrentMapLocation(latlng,
                snippet: state.locationState.data?.address);
          }
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            GoogleMap(
              onMapCreated: onMapCreated,
              initialCameraPosition: _kInitialPosition,
              mapType: MapType.terrain,
              // myLocationEnabled: true,
              padding: const EdgeInsets.only(
                  bottom: 150, left: 10, right: 10, top: 150),
              markers: {..._mapMarkers},
              zoomControlsEnabled: false,
              onTap: _onMapTapped,
            ),
            if (_isMapCreated)
              if (!isOnlyForPreview)
                const _SelectableMapWidgets()
              else
                _OnlyMapAddressPreviewWidget(
                  addressEntity: widget.initialMapAddress!,
                  onAddressTapped: () {
                    _setMapPosition(widget.initialMapAddress!.getAsaLtLng);
                  },
                ),
          ],
        ),
      ),
    );
  }

  // Timer? _getLocationAddressDebounceTimer;

  // void _getTappedLocationAddress(LatLng tappedPoint) {
  //   _getLocationAddressDebounceTimer?.cancel();
  //   _getLocationAddressDebounceTimer = null;
  //   _getLocationAddressDebounceTimer =
  //       Timer.periodic(const Duration(milliseconds: 850), (timer) {
  //     MapsMainCubit.of(context).getLocationAddress(GetMapLocationAddressParams(
  //       lat: tappedPoint.latitude,
  //       long: tappedPoint.longitude,
  //     ));
  //     _getLocationAddressDebounceTimer?.cancel();
  //     _getLocationAddressDebounceTimer = null;
  //   });
  // }

  Future<void> _setCurrentMapLocation(LatLng latLng, {String? snippet}) async {
    _setMapPosition(latLng);
    _mapMarkers.clear();
    final icon = await createAnimatedMarker(
      ringColor: AppColors.primary,
      outerRingColor: AppColors.primary200,
    );
    _mapMarkers.add(
      Marker(
        markerId: MarkerId(_uuidObj.v4()),
        position: latLng,
        icon: icon,
      ),
    );
    if (context.mounted) {
      MapsMainCubit.of(context).getLocationAddress(GetMapLocationAddressParams(
        lat: latLng.latitude,
        long: latLng.longitude,
      ));
    }

    setState(() {});
  }

  void _setMapPosition(LatLng latLng) async {
    if (_isMapCreated == false) {
      return;
    }
    await _mapController
        .animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
      target: latLng,
      zoom: 14.0,
    )));
  }

  Future<void> _onMapTapped(LatLng tappedPoint) async {
    if (widget.onlyPreviewAddress) {
      return;
    }
    _setCurrentMapLocation(tappedPoint);
    setState(() {});
    // _getTappedLocationAddress(tappedPoint);
  }

  void onMapCreated(GoogleMapController controller) {
    setState(() {
      _mapController = controller;
      _isMapCreated = true;
    });
    // Log any style errors to the console for debugging.
    if (kDebugMode) {
      _mapController.getStyleError().then((String? error) {
        if (error != null) {
          debugPrint(error);
        }
      });
    }
    _setInitialMapAddress();
  }

  void _setInitialMapAddress() {
    final address = widget.initialMapAddress;

    if (address != null) {
      MapsMainCubit.of(context).setLocationAddressData(address);
    }
  }

  @override
  void dispose() {
    _mapController.dispose();
    // _getLocationAddressDebounceTimer?.cancel();
    // _getLocationAddressDebounceTimer = null;
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.dispose();
  }
}
