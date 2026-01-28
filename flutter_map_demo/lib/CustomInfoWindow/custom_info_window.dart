import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomInfoWindowMarker extends StatefulWidget {
  const CustomInfoWindowMarker({super.key});

  @override
  State<CustomInfoWindowMarker> createState() => _CustomInfoWindowMarkerState();
}

class _CustomInfoWindowMarkerState extends State<CustomInfoWindowMarker> {
  final CustomInfoWindowController _customInfoWindowController =
      CustomInfoWindowController();

  final List<Marker> myMarker = [];

  final List<LatLng> latlngForMarkers = <LatLng>[
    const LatLng(39.89753074815001, 32.85860821797337),
    const LatLng(39.893019964817746, 32.83406064596086),
    const LatLng(39.89104434578947, 32.8506259691611),
    const LatLng(39.874512768782296, 32.83963964082104),
    const LatLng(39.90158032259427, 32.838609672539164),
    const LatLng(39.871350897683094, 32.841527916004495),
    const LatLng(39.887290512761375, 32.82779500557942),
  ];

  onLoadData() {
    for (int a = 0; a < latlngForMarkers.length; a++) {
      myMarker.add(
        Marker(
            markerId: MarkerId(a.toString()),
            icon: BitmapDescriptor.defaultMarker,
            position: latlngForMarkers[a],
            onTap: () {
              _customInfoWindowController.addInfoWindow!(
                  Container(
                    height: 300,
                    width: 200,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(10.0)),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 300,
                            height: 90,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                    'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg'),
                                fit: BoxFit.fitWidth,
                                filterQuality: FilterQuality.high,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(10.0),
                              ),
                            ),
                          ),
                          const Padding(
                            padding:
                                EdgeInsets.only(top: 10, left: 10, right: 10),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Toyota Cars',
                                    maxLines: 2,
                                    overflow: TextOverflow.fade,
                                    softWrap: false,
                                  ),
                                ),
                                Spacer(),
                                Text('3min...'),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.only(top: 10, left: 10, right: 10),
                            child: Text(
                              'Toyota Cars Showroom,buy one for good price here...',
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  latlngForMarkers[a]);
            }),
      );
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    onLoadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(39.89753074815001, 32.85860821797337),
              zoom: 14,
            ),
            markers: Set<Marker>.of(myMarker),
            onTap: (position) {
              //Kullanıcı haritada herhangi bir yere tıkladığında
              //çağrılarak, varsa açık olan bilgi penceresi (info window) kapatılır. Bu, marker'a tıkladığında açılan pencerelerin kapanmasını sağlar.
              _customInfoWindowController.hideInfoWindow!();
            },
            // haritadaki kamera hareket ederken bilgi penceresi de doğru yerde kalacak şekilde ayarlanır.
            onCameraMove: (position) {
              _customInfoWindowController.onCameraMove!();
            },
            /*GoogleMapController controller parametresi ile oluşturulan harita kontrolcüsü _customInfoWindowController.googleMapController'a atanır. Bu sayede _customInfoWindowController ile haritayı yönetmek mümkün olur */
            onMapCreated: (GoogleMapController controller) {
              _customInfoWindowController.googleMapController = controller;
            },
          ),

          /*Bu widget, harita üzerindeki marker'lara tıklandığında açılacak olan özelleştirilmiş bilgi penceresini temsil eder. */
          CustomInfoWindow(
            controller: _customInfoWindowController,
            height: 150,
            width: 200,
            //bilgi penceresinin marker'a göre ne kadar yukarıda (veya aşağıda) yerleştirileceğini ayarlıyor.
            offset: 40,
          ),
        ],
      ),
    );
  }
}
