import 'dart:async';
import 'package:alama/utils/constants/icons_strings.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' hide ClusterManager;
import '../../../../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../../../../data/services/exporter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => MapScreenState();
}

class MapScreenState extends State<MapScreen> {
  static const double zoom = 10.0;

  GoogleMapController? _controller;
  MapType mapType = MapType.normal;
  bool _isLoading = false;
  String lat = "";
  String long = "";
  Set<Marker> markers = {};

  Marker get locationMarker => Marker(
    markerId: MarkerId(TTexts.myLocationTitle.tr),
    position: LatLng(
      double.tryParse(lat) ?? 25.276987,
      double.tryParse(long) ?? 55.296249,
    ),
  );

  final CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(25.276987, 55.296249),
    zoom: zoom,
  );

  @override
  void initState() {
    super.initState();
    // _loadMapStyles();
  }

  // Future _loadMapStyles() async {
  //   _darkMapStyle = await rootBundle.loadString(TImage.darkMapStyle);
  // }

  Future<void> _getCurrentLocation() async {
    setState(() => _isLoading = true);

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showAlert(TTexts.locationServiceTitle, TTexts.locationServiceSubTitle);
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        _showAlert(TTexts.locationServiceDeniedTitle,
            TTexts.locationServicesDeniedRequiresSubTitle);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showAlert(TTexts.locationServiceDeniedPermanentlyTitle,
          TTexts.locationServiceDeniedPermanentlySubTitle);
      return;
    }

    try {
      final Position position = await Geolocator.getCurrentPosition();
      lat = position.latitude.toString();
      long = position.longitude.toString();

      final CameraPosition camera = CameraPosition(
        target: LatLng(position.latitude, position.longitude),
        zoom: zoom,
      );

      _controller?.animateCamera(CameraUpdate.newCameraPosition(camera));
      setState(() {
        markers.add(locationMarker);
      });
    } catch (e) {
      debugPrint("Location error: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showAlert(String titleKey, String subtitleKey) {
    setState(() => _isLoading = false);
    THelperFunctions.showGeneralAlert(
      titleKey.tr,
      subtitleKey.tr,
      TTexts.insuranceAppName.tr,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Align(
            alignment: Alignment.topCenter,
            child: NetworkCheckerContainer(),
          ),

          // Map
          GoogleMap(
            zoomGesturesEnabled: true,
            zoomControlsEnabled: false,
            mapType: mapType,
            style: THelperFunctions.isDarkMode(context) ? TImage.darkMapStyle : null,
            initialCameraPosition: _initialCameraPosition,
            markers: markers,
            onMapCreated: (GoogleMapController controller) {
              _controller = controller;
            },
          ),

          // Map Buttons
          PositionedDirectional(
            top: TSizes.appBarHeight,
            end: TSizes.sm,
            child: SizedBox(
              width: 56,
              child: Column(
                children: [
                  TCircularIcon(
                    icon: TIcons.clearIcon,
                    onPressed: () => Get.back(),
                  ),
                  const SizedBox(height: TSizes.sm),

                  TCircularIcon(
                    icon: TIcons.myLocationIcon,
                    isAnimated: _isLoading,
                    animatedIcon: TImage.loadingAnimation,
                    height: TSizes.iconLg,
                    width: TSizes.iconLg,
                    padding: TSizes.sm,
                    onPressed: _getCurrentLocation,
                  ),
                  const SizedBox(height: TSizes.sm),

                  TCircularIcon(
                    icon: TIcons.mapMapIcon,
                    removeColor: true,
                    onPressed: () {
                      setState(() {
                        mapType = mapType == MapType.normal
                            ? MapType.satellite
                            : MapType.normal;
                      });
                    },
                  ),
                  const SizedBox(height: TSizes.sm),

                  TCircularIcon(
                    icon: TIcons.zoomInIcon,
                    onPressed: () => _controller?.animateCamera(CameraUpdate.zoomIn()),
                  ),
                  const SizedBox(height: TSizes.sm),

                  TCircularIcon(
                    icon: TIcons.zoomOutIcon,
                    onPressed: () => _controller?.animateCamera(CameraUpdate.zoomOut()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
