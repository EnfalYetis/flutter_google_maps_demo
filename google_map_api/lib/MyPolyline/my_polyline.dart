import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyPolyline extends StatefulWidget {
  const MyPolyline({super.key});

  @override
  State<MyPolyline> createState() => _MyPolylineState();
}

class _MyPolylineState extends State<MyPolyline> {
  final Completer<GoogleMapController> _controller = Completer();

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(39.89582291565854, 32.85962783342756),
    zoom: 14,
  );

  final Set<Marker> myMarker = {};
  final Set<Polyline> _myPolyline = {};

  List<LatLng> myPoints = [
    const LatLng(39.90365631054146, 32.82637390926672),
    const LatLng(39.87712517203696, 32.857494557719654),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    for (int a = 0; a < myPoints.length; a++) {
      myMarker.add(
        Marker(
          markerId: MarkerId(a.toString()),
          position: myPoints[a],
          infoWindow: InfoWindow(
            title: 'Adventure Place',
            snippet: '10 out 10 Star',
          ),
          icon: BitmapDescriptor.defaultMarker,
        ),
      );
      setState(() {});
      _myPolyline.add(
        Polyline(
          polylineId: const PolylineId('First'),
          points: myPoints,
          color: Colors.cyan,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Polyline'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),
      body: SafeArea(
        child: GoogleMap(
          initialCameraPosition: _initialPosition,
          mapType: MapType.normal,
          markers: myMarker,
          polylines: _myPolyline,
          onMapCreated: (GoogleMapController controller) {
            //Future<GoogleMapController> nesnesi tamamlanır
            //bu nesne harityı kontrol etmek için hazır hale gelir
            _controller.complete(controller);
          },
        ),
      ),
    );
  }
}
