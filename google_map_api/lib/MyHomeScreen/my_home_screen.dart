import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  /* completer bir future nesnesi üretir.
  Bu completer gelecekte bir googleMapController nesnesi ile tamamlanacak bir future'ı temsil eder*/
  final Completer<GoogleMapController> _controller = Completer();

  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(39.89582291565854, 32.85962783342756),
    zoom: 14,
  );

  final List<Marker> myMarker = [];
  final List<Marker> markerList = [
    const Marker(
      markerId: MarkerId('First'),
      position: LatLng(39.89582291565854, 32.85962783342756),
      infoWindow: InfoWindow(
        title: 'My Position',
      ),
    ),
    const Marker(
      markerId: MarkerId('Second'),
      position: LatLng(39.88709293690792, 32.85534665711972),
      infoWindow: InfoWindow(
        title: 'My second position',
      ),
    )
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    myMarker.addAll(markerList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GoogleMap(
          initialCameraPosition: _initialPosition,
          mapType: MapType.normal,
          markers: Set<Marker>.of(myMarker),
          onMapCreated: (GoogleMapController controller) {
            //Future<GoogleMapController> nesnesi tamamlanır
            //bu nesne harityı kontrol etmek için hazır hale gelir
            _controller.complete(controller);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.location_searching),
        onPressed: () async {
          GoogleMapController controller = await _controller.future;
          controller.animateCamera(
              CameraUpdate.newCameraPosition(const CameraPosition(
            target: LatLng(39.88709293690792, 32.85534665711972),
            zoom: 14,
          )));
          setState(() {});
        },
      ),
    );
  }
}
