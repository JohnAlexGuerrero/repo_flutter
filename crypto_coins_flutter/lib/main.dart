import 'package:crypto_coins_flutter/widgets/crypto_list_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async{
  List currencies = await getCurrencies();

  runApp(MaterialApp(
    home: CryptoListWidget(currencies),
  ));
  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crypto Coins',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CryptoListWidget([]),
    );
  }
}


  Future<List<dynamic>> getCurrencies() async {
    String apiUrl = 'https://pokeapi.co/api/v2/pokemon?limit=100&offset=0';
    http.Response response = await http.get(Uri.parse(apiUrl));
    final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
    print(jsonResponse['results']);
    return jsonResponse['results'] as List<dynamic>;
  }