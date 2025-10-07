import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Necesario para SystemUiOverlayStyle

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(
            255,
            255,
            255,
            255,
          ), // Fondo transparente
          elevation: 0, // Sin sombra
          systemOverlayStyle:
              SystemUiOverlayStyle.light, // Texto e iconos claros
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: <Color>[
                  Color.fromARGB(255, 61, 10, 128),
                  Color.fromARGB(255, 112, 26, 128),
                ],
                begin: FractionalOffset(0.0, 0.0),
                end: FractionalOffset(1.0, 1.0),
                stops: <double>[0.0, 1.0],
                tileMode: TileMode.clamp,
              ),
            ),
          ),
          title: const Text(
            'SplashScreen de Luz',
            style: TextStyle(
              color: Colors.white, // Color blanco explícito
              fontWeight: FontWeight.normal, // Negrita normal (no bold)
            ),
          ),
          centerTitle: true,
        ),
        body: const Center(child: Text('Holap')),
      ),
    );
  }
}
