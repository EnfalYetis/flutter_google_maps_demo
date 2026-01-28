import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PlacesApiGoogleMapSearch extends StatefulWidget {
  const PlacesApiGoogleMapSearch({super.key});

  @override
  State<PlacesApiGoogleMapSearch> createState() =>
      _PlacesApiGoogleMapSearchState();
}

class _PlacesApiGoogleMapSearchState extends State<PlacesApiGoogleMapSearch> {
  /*Bir oturum boyunca yapılan her isteğe bu token eklenir, 
  böylece bu istekler Google tarafından aynı oturumun parçası olarak değerlendirilir.*/
  String tokenForSession = '37456';
  //sessiontoken, bir oturum boyunca yapılan tüm isteklerin birbiriyle bağlantılı olduğunu belirtmek için kullanılır. Böylece, aynı oturum içinde yapılan autocomplete istekleri arasında tutarlılık sağlanır.

  var uuid = const Uuid();
  List<dynamic> listForPlaces = [];

  final TextEditingController _controller = TextEditingController();

  //builde kadar olan kıd kısmında,kullanıcının girdiği metni kullanarak Google Places Autocomplete API'den yer önerileri almak ve bu verileri widget'a yansıtmak için tasarlanmış.

  /// Bu metot, Google Places Autocomplete API'si için bir URL oluşturuyor.
  /// input parametresi, kullanıcı tarafından girilen metni temsil ediyor ve 
  /// bu metin API istek URL'sine ekleniyor. API anahtarı (googlePlacesApiKey) ve oturum token'ı (tokenForSession) da bu isteğe ekleniyor.
  Future<void> makeSuggestion(String input) async {
    String googlePlacesApiKey = dotenv.env['GOOGLE_PLACES_API_KEY'] ?? '';
    String groundURL =
        'https://maps.googleapis.com/maps/api/place/autocomplete/json';

    //Bu satırda request, Google Places API'ye yapılacak olan tam isteği (URL) oluşturur.
    String request =
        '$groundURL?input=$input&key=$googlePlacesApiKey&sessiontoken=$tokenForSession';
    // Bu URL, Google API'ye gönderildiğinde ilgili autocomplete sonuçlarını döndürür

    //responseResult, HTTP isteğinin yanıtını temsil eden bir http.Response nesnesidir.
    var responseResult = await http.get(Uri.parse(request));

    var Resultdata = responseResult.body.toString();
    print('Result Data');
    print(Resultdata);

    if (responseResult.statusCode == 200) {
      setState(() {
        listForPlaces =
            jsonDecode(responseResult.body.toString())['predictions'];
      });
    } else {
      throw Exception('Showing data failed,Try again');
    }
  }

  void onModify() {
    tokenForSession ??= uuid.v4();

    makeSuggestion(_controller.text);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener(() {
      onModify();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.orange,
              Colors.teal,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [0.0, 1.0],

            // Desenin taşan kısmını son renk ile doldurur
            tileMode: TileMode.clamp,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            centerTitle: true,
            title: const Text('Places Api Google Maps Search'),
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.teal,
                    Colors.orange,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.0, 1.0],

                  // Desenin taşan kısmını son renk ile doldurur
                  tileMode: TileMode.clamp,
                ),
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                TextFormField(
                  controller: _controller,
                  decoration: const InputDecoration(hintText: 'Search Here'),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: listForPlaces.length,
                    itemBuilder: (context, index) {
                      /*itemBuilder: Liste öğelerini oluşturmak için bir işlevdir. Her çağrıldığında bir ListTile döner. 
                    context ve index parametreleriyle, her bir öğenin içeriği belirlenir.*/
                      return ListTile(
                          onTap: () async {
                            List<Location> locations =
                                await locationFromAddress(listForPlaces[index]);
                            print(locations.last.latitude);
                            print(locations.last.longitude);
                          },
                          title: Text(
                            (listForPlaces[index]['description']),
                          ));
                    },
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
