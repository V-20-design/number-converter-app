import 'package:flutter/material.dart';
import 'package:number_converter_app/screens/converter_screen.dart';

void main() {
  runApp(NumberConverterApp());
}

class NumberConverterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number System Converter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: ConverterScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}