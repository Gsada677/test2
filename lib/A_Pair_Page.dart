import 'package:flutter/material.dart';
import 'dart:math';

class APairPage extends StatefulWidget {
  @override
  _APairPageState createState() => _APairPageState();
}

class _APairPageState extends State<APairPage> {
  List<Color> colors = [Colors.red, Colors.blue];
  List<Color> cards = [Colors.white, Colors.white, Colors.white, Colors.white];

  bool checked = false;
  int stop = 0;
  String soobshenya = '';

  double offsetX = 0;
  double angle = 0;

  void randomColor(int index) {
    if (checked) return;

    setState(() {
      cards[index] = colors[Random().nextInt(colors.length)];
      stop++;

      if (stop >= 3) {
        checked = true;
        soobshenya = 'У вас закончились попытки';
        shake();
      }
    });
  }

  Future<void> shake() async {
    List<double> moves = [-12, 12, -10, 10, -8, 8, -5, 5, 0];

    for (int i = 0; i < moves.length; i++) {
      setState(() {
        offsetX = moves[i];
        angle = (i % 2 == 0) ? -0.03 : 0.03;
      });
      await Future.delayed(Duration(milliseconds: 40));
    }

    setState(() {
      offsetX = 0;
      angle = 0;
    });
  }

  void GameOver() {
    setState(() {
      cards = [Colors.white, Colors.white, Colors.white, Colors.white];
      checked = false;
      stop = 0;
      soobshenya = '';
      offsetX = 0;
      angle = 0;
    });
  }

  Widget buildBox(int index) {
    return GestureDetector(
      onTap: () => randomColor(index),
      child: Container(
        width: 150,
        height: 155,
        decoration: BoxDecoration(
          color: cards[index],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: checked ? Colors.red : Colors.grey,
            width: 3,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Find a Pair')),
      body: Center(
        child: Transform.translate(
          offset: Offset(offsetX, 0),
          child: Transform.rotate(
            angle: angle,
            child: Container(
              width: 350,
              height: 470,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: checked ? Colors.red : Colors.grey,
                  width: 2,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 10,
                    left: 80,
                    child: Text(
                      'Find a pair',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 40,
                    left: 100,
                    child: Text(
                      'Попытки: $stop / 3',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),

                  if (checked)
                    Positioned(
                      top: 70,
                      left: 20,
                      right: 20,
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            soobshenya,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                  if (checked)
                    Positioned(
                      top: 120,
                      left: 110,
                      child: TextButton(
                        onPressed: GameOver,
                        child: Text('Restart'),
                      ),
                    ),

                  Positioned(top: 90, left: 0, child: buildBox(0)),
                  Positioned(top: 90, right: 0, child: buildBox(1)),
                  Positioned(bottom: 20, left: 0, child: buildBox(2)),
                  Positioned(bottom: 20, right: 0, child: buildBox(3)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}