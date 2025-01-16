// import 'package:flutter/material.dart';
// import 'package:geocoding/geocoding.dart';

// class TransformLatLngToAddress extends StatefulWidget {
//   const TransformLatLngToAddress({super.key});

//   @override
//   State<TransformLatLngToAddress> createState() =>
//       _TransformLatLngToAddressState();
// }

// class _TransformLatLngToAddressState extends State<TransformLatLngToAddress> {
//   String placeM = '';
//   String addressOnScreen = '';
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             Colors.orange,
//             Colors.teal,
//           ],
//           begin: Alignment.centerLeft,
//           end: Alignment.centerRight,
//           stops: [0.0, 1.0],

//           // Desenin taşan kısmını son renk ile doldurur
//           tileMode: TileMode.clamp,
//         ),
//       ),
//       child: Scaffold(
//           backgroundColor: Colors.transparent,
//           body: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Text(placeM),
//               Text(addressOnScreen),
//               GestureDetector(
//                 onTap: () async {
//                   List<Location> location =
//                       await locationFromAddress('Türkiye');
//                   List<Placemark> placemark = await placemarkFromCoordinates(
//                       39.887026769343336, 32.855879511892645);
//                   setState(() {
//                     placeM =
//                         '${placemark.reversed.last.country} ${placemark.reversed.last.locality}';

//                     addressOnScreen =
//                         '${location.last.latitude} ${location.last.longitude}';
//                   });
//                 },
//                 child: Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Container(
//                       height: 60,
//                       decoration: BoxDecoration(color: Colors.redAccent),
//                       child: Center(
//                         child: Text('Hit to convert'),
//                       ),
//                     )),
//               )
//             ],
//           )),
//     );
//   }
// }
