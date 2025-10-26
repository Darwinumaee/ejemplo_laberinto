import 'package:flutter/material.dart';

void main() {
  runApp(Laberinto());
}

class Laberinto extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LaberintoScreen(),
    );
  }
}

class LaberintoScreen extends StatefulWidget {
  @override
  _LaberintoScreenState createState() => _LaberintoScreenState();
}

class _LaberintoScreenState extends State<LaberintoScreen> {
  //Esta clase la utilizaré para establecer el tamaño del laberinto
  final int rows = 5;
  final int columns = 5;

  //posición inicial del jugador
  int playerRow = 0;
  int playerColum = 0;

  //posición de la meta
  final int metaRow = 4;
  final int metaColum = 4;

  //Caminos del laberinto
  final List<List<int>> laberin = [
    [0, 1, 0, 0, 0],
    [0, 1, 0, 1, 0],
    [0, 0, 0, 1, 0],
    [1, 1, 0, 1, 0],
    [0, 0, 0, 1, 0],
  ];

  void moverJugador(int newRow, int newColum) {
    //validar si el movimiento es correcto
    if (newRow >= 0 &&
        newRow < rows &&
        newColum >= 0 &&
        newColum < columns &&
        laberin[newRow][newColum] == 0) {
      setState(() {
        playerRow = newRow;
        playerColum = newColum;
      });

      //Verifica si el jugador llegó a la meta

      if (playerRow == metaRow && playerColum == metaColum) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("¡Felicidades!"),
            content: Text("Llegaste a la meta"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Ok"),
              )
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("JUEGO DEL LABERINTO")),
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          //construye el laberinto como cuadricula
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
              ),
              itemCount: rows * columns,
              itemBuilder: (context, index) {
                int row = index ~/ columns;
                int colum = index % columns;

                //Aquí se establece el color del cuadro
                Color color;
                if (row == playerRow && colum == playerColum) {
                  color = Colors.blue; //Resalta la posición del jugador
                } else if (row == metaRow && colum == metaColum) {
                  color = Colors.green; //Resalta la posición de la meta
                } else if (laberin[row][colum] == 1) {
                  color = Colors.brown; //Pared
                } else {
                  color = Colors.white; //Camino
                }

                return Container(
                  margin: EdgeInsets.all(2),
                  color: color,
                );
              },
            ),
          ),
          //Botones de control para moverse
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => moverJugador(playerRow - 1, playerColum),
                      child: Icon(Icons.arrow_upward),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => moverJugador(playerRow, playerColum - 1),
                      child: Icon(Icons.arrow_back),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => moverJugador(playerRow + 1, playerColum),
                      child: Icon(Icons.arrow_downward),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => moverJugador(playerRow, playerColum + 1),
                      child: Icon(Icons.arrow_forward),
                    ),
                  ],
                )
              ],
            ),
          )
        ]));
  }
}
