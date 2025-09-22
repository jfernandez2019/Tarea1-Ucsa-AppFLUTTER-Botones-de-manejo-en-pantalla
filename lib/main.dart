import 'package:flutter/material.dart';
import 'package:mi_primera_app/presentation/counter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //Manejo aqui por variable el color para cambiar solo en este lugar cuando crece el programa
    final colorScaffold = Colors.orange;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: colorScaffold),
        scaffoldBackgroundColor: Color(0xFFFFF1E6),
        //el sector de arriba del telefono es appbar por lo tanto ahi es donde va el color naranja
        //de la imagen
        appBarTheme: AppBarTheme(
          backgroundColor: colorScaffold,
          foregroundColor: Colors.white,
        )
      ),
      home: CounterScreen(),
    );
  }
}
