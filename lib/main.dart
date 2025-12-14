import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'currency_converter_material_page.dart';
import 'currency_converter_cupertino_page.dart';

void main() {
  // choose one of the following lines to run the desired app:
  runApp(const MyCupertinoApp());
  // runApp(const MyApp()); 
}


class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CurrencyConverterMaterialPage(),
    );
  }
}



class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      home: CurrencyConverterCupertinoPage(),
    );
  }
}