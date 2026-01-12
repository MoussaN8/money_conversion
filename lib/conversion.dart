import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Conversion extends StatefulWidget {
  const Conversion({super.key});

  @override
  State<Conversion> createState() => _Conversion();
}

class _Conversion extends State<Conversion> {
  final TextEditingController _controller = TextEditingController();
  double _resultat = 0;
  void convertir() {
    double euro = double.tryParse(_controller.text) ?? 0;
    setState(() {
      _resultat = euro * 650;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Conversion Euro en FCFA"),
      ),
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "$_resultat FCFA",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 50),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black)),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black, width: 3.0)),
                hintText: "veuillez entrez la somme en euro",
                prefixIcon: Icon(Icons.euro),
              ),
            ),
          ),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: Colors.blue),
              onPressed: () {
                if (kDebugMode) {
                  print("Boutton cliqué");
                  convertir();
                }
              },
              child: Text("Convertir"))
        ],
      )),
    );
  }
}
