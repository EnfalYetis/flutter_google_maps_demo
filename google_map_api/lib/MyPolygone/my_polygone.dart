import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyPolygone extends StatefulWidget {
  const MyPolygone({super.key});

  @override
  State<MyPolygone> createState() => _MyPolygoneState();
}

class _MyPolygoneState extends State<MyPolygone> {
  final Completer<GoogleMapController> _controller = Completer();

  static final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(39.89582291565854, 32.85962783342756),
    zoom: 14,
  );

  final Set<Polygon> _myPolygone = HashSet<Polygon>();

  List<LatLng> points = [
    const LatLng(39.89751317108468, 32.84393614655156),
    const LatLng(39.90365631054146, 32.859314478681824),
    const LatLng(39.89849052556416, 32.867868107203975),
    const LatLng(39.89074111791455, 32.86340930084668),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _myPolygone.add(
      Polygon(
        polygonId: const PolygonId('First'),
        points: points,
        fillColor: Colors.cyan.withOpacity(0.3),
        geodesic: true,
        strokeWidth: 4,
        strokeColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('My Polygone'),
          centerTitle: true,
          backgroundColor: Colors.cyan),
      body: SafeArea(
        child: GoogleMap(
          initialCameraPosition: _initialPosition,
          mapType: MapType.normal,
          polygons: _myPolygone,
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
