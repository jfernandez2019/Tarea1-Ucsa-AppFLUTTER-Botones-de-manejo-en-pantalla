import 'package:flutter/material.dart';

///Anotaciones importantes
///En flutter StateFulwidget permite la modificacion del estado
///es decir el numero podra cambiar en ejecucion,
///StateLessWidget se dibuja y ya queda ahi no cambia

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  ///El guion bajo en principio dice que es una funcion privada, solo sirve para este objeto dart
  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

//Se crea una clase nueva para manejar los eventos
class _CounterScreenState extends State<CounterScreen> {
  int contador = 0;

  void incrementar() => setState(() => contador++); //Suma
  void decrementar() => setState(() { //lo utilizo con un callback para controlar la funcion
    if (contador > 0) contador--;
  }); //resta
  void resetear() => setState(() => contador = 0); //vuelve a cero

  @override
  Widget build(BuildContext context) {
    //Scaffold seria como todo lo que vemos en la pantalla
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador'),
        //Comento aqui el action para saber que en el appbar tambien se puede hacer una accion
        /*actions: [
          IconButton(
            tooltip: 'Reiniciar',
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: resetear,
          ),
        ],*/
      ),

      // Centro con número grande y "Clicks"
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$contador',
                style: TextStyle(fontSize: 160, fontWeight: FontWeight.w100),
              ),
              // Texto "Clicks"
              Text('Clicks', style: TextStyle(fontSize: 25)),
            ],
          ),
        ),
      ),
      //para que funcione bien , debe tener un padre floating que le diga la direccion
      //row para que aparezca en fila
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //luego de que floating padre decida la direccion se agregan floating hijos botones visibles
        children: [
          FloatingActionButton(
            onPressed: () {
              resetear();
            },
            child: Icon(Icons.refresh),
          ),
          FloatingActionButton(
            onPressed: () {
              incrementar();
            },
            child: Icon(Icons.plus_one),
          ),
          FloatingActionButton(
            onPressed: () {
              decrementar();
            },
            child: Icon(Icons.exposure_minus_1),
          ),
        ],
      ),
    );
  }
}
