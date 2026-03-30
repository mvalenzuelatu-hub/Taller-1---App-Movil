import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  int numero = 0;
  void aleatorio() {
    setState(() {
      numero = Random().nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Número aleatorio',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Número aleatorio del 1 al 100'),
          backgroundColor: Colors.brown),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$numero', style: TextStyle(fontSize: 60)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: aleatorio,
                child: const Text(
                  'Generar número',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}