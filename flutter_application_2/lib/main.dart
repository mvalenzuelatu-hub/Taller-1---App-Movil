import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  Color colorDeFondo = Colors.white;

  void cambiarColor() {
    setState(() {
      colorDeFondo =
          Colors.primaries[Random().nextInt(Colors.primaries.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cambio color',
      home: Scaffold(
        backgroundColor: colorDeFondo,
        appBar: AppBar(title: const Text('Cambiar Color'),
        backgroundColor: Colors.brown),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: cambiarColor,
                child: const Text('Cambiar color de fondo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}