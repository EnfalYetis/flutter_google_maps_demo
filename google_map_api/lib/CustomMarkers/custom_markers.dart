import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomMarkers extends StatefulWidget {
  const CustomMarkers({super.key});

  @override
  State<CustomMarkers> createState() => _CustomMarkersState();
}

class _CustomMarkersState extends State<CustomMarkers> {
  List<String> images = [
    'images/1.png',
    'images/2.png',
    'images/3.png',
    'images/4.png',
    'images/5.png',
    'images/6.png',
  ];

  final List<LatLng> latlngForImages = <LatLng>[
    const LatLng(39.89753074815001, 32.85860821797337),
    const LatLng(39.893019964817746, 32.83406064596086),
    const LatLng(39.89104434578947, 32.8506259691611),
    const LatLng(39.874512768782296, 32.83963964082104),
    const LatLng(39.90158032259427, 32.838609672539164),
    const LatLng(39.871350897683094, 32.841527916004495),
    const LatLng(39.887290512761375, 32.82779500557942),
  ];

  final Completer<GoogleMapController> _controller = Completer();

  static final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(39.89582291565854, 32.85962783342756),
    zoom: 14,
  );

  final List<Marker> myMarker = [];

/*  Bu fonksiyon bir resim dosyasını okur, işleme tabi tutar ve PNG formatında Uint8List olarak döner */
  Future<Uint8List> getImagesFromMarkers(String path, int width) async {
    /*uygulamanın assets klasöründen belirli bir path ile belirtilen dosyayı asenkron olarak yükler. path parametresi, resmin bulunduğu dosya yolunu belirtir ve ByteData formatında döner.*/
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetHeight: width);
    ui.FrameInfo frameInfo = await codec.getNextFrame();
    return (await frameInfo.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  packData() async {
    for (int a = 0; a < images.length; a++) {
      final Uint8List iconMaker = await getImagesFromMarkers(images[a], 90);
      myMarker.add(Marker(
          markerId: MarkerId(a.toString()),
          position: latlngForImages[a],
          icon: BitmapDescriptor.fromBytes(iconMaker),
          infoWindow: InfoWindow(
            title: 'Title Marker: $a',
          )));
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    packData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GoogleMap(
          initialCameraPosition: _initialPosition,
          mapType: MapType.hybrid,
          markers: Set<Marker>.of(myMarker),
          onMapCreated: (GoogleMapController controller) {
            _controller.complete(controller);
          },
        ),
      ),
    );
  }
}
