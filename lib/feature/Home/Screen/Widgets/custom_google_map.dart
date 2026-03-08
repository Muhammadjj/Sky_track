part of 'widget.dart';

class CustomGoogleMap extends StatefulWidget {
  const CustomGoogleMap({super.key});

  @override
  State<CustomGoogleMap> createState() => _CustomGoogleMapState();
}

class _CustomGoogleMapState extends State<CustomGoogleMap> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  String? _mapStyle;
  BitmapDescriptor? _customIcon;

  static final CameraPosition _kGooglePlex = CameraPosition(
    target: LatLng(
      LocationModel.instance.position!.latitude,
      LocationModel.instance.position!.longitude,
    ),
    zoom: 15.4746,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCustomMarkerIcon();
    });
    _loadMapStyle();
  }

  //! Load and resize custom marker icon
  Future<void> _loadCustomMarkerIcon() async {
    try {
      final data = await rootBundle.load(AppImages.marker_icon);
      final bytes = data.buffer.asUint8List();
      final image = img.decodeImage(bytes);
      final resizedImage = img.copyResize(image!, width: 200, height: 200);
      final resizedBytes = Uint8List.fromList(img.encodePng(resizedImage));

      final customIcon = BitmapDescriptor.fromBytes(resizedBytes);
      if (mounted) {
        setState(() {
          _customIcon = customIcon;
        });
      }
    } on Exception catch (error) {
      ErrorHandler.handle(error).failure!;
    }
  }

  //! Load custom map style
  Future<void> _loadMapStyle() async {
    try {
      final style = await rootBundle.loadString(AppImages.map_Theme);
      setState(() {
        _mapStyle = style;
      });
    } on Exception catch (error) {
      ErrorHandler.handle(error).failure!;
    }
  }

  //! Apply custom map style
  void _applyMapStyle(GoogleMapController controller) {
    if (_mapStyle != null) {
      controller.setMapStyle(_mapStyle);
    }
  }

  //! Create markers
  Set<Marker> _createMarkers() {
    return {
      Marker(
        markerId: const MarkerId('currentLocation'),
        position: LatLng(
          LocationModel.instance.position!.latitude,
          LocationModel.instance.position!.longitude,
        ),
        draggable: true,
        icon: _customIcon ?? BitmapDescriptor.defaultMarker,
        infoWindow: InfoWindow(
          title: '${LocationModel.instance.city} 🌇',
          snippet: 'This is your current location',
          onTap: () {},
        ),
      ),
    };
  }

  //! Create polygons
  Set<Polygon> _createPolygons() {
    return {
      Polygon(
        polygonId: const PolygonId('currentLocationPolygon'),
        points: _createPolygonPoints(),
        fillColor: const Color.fromARGB(255, 243, 33, 33).withOpacity(0.3),
        strokeColor: const Color.fromARGB(255, 255, 0, 0),
        strokeWidth: 2,
        consumeTapEvents: true,
        geodesic: true,
        holes: _createPolygonHoles(),
      ),
    };
  }

  //! Create polygon points
  List<LatLng> _createPolygonPoints() {
    return [
      LatLng(
        LocationModel.instance.position!.latitude + 0.001,
        LocationModel.instance.position!.longitude + 0.001,
      ),
      LatLng(
        LocationModel.instance.position!.latitude + 0.001,
        LocationModel.instance.position!.longitude - 0.001,
      ),
      LatLng(
        LocationModel.instance.position!.latitude - 0.001,
        LocationModel.instance.position!.longitude - 0.001,
      ),
      LatLng(
        LocationModel.instance.position!.latitude - 0.001,
        LocationModel.instance.position!.longitude + 0.001,
      ),
    ];
  }

  //! Create polygon holes
  List<List<LatLng>> _createPolygonHoles() {
    return [
      [
        LatLng(
          LocationModel.instance.position!.latitude + 0.0005,
          LocationModel.instance.position!.longitude + 0.0005,
        ),
        LatLng(
          LocationModel.instance.position!.latitude + 0.0005,
          LocationModel.instance.position!.longitude - 0.0005,
        ),
        LatLng(
          LocationModel.instance.position!.latitude - 0.0005,
          LocationModel.instance.position!.longitude - 0.0005,
        ),
        LatLng(
          LocationModel.instance.position!.latitude - 0.0005,
          LocationModel.instance.position!.longitude + 0.0005,
        ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: GoogleMap(
          initialCameraPosition: _kGooglePlex,
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
            _applyMapStyle(controller);
          },
          myLocationEnabled: true,
          trafficEnabled: true,
          markers: _createMarkers(),
          polygons: _createPolygons(),
        ),
      ),
    );
  }
}
