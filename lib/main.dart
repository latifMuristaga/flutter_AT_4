import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  double degre = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("La valeur du compteur est : $compteur"),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    compteur++;
                  });
                },
                child: Text("Incrémenter"),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    child: Text("-"),
                  ),

                  SizedBox(width: 10),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    child: Text("Réinitialiser"),
                  ),

                  SizedBox(width: 10),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    child: Text("+"),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Text("Merci de choisir le degré de rotation"),

              Slider(
                value: degre,
                min: 0,
                max: 360,
                onChanged: (value) {
                  setState(() {
                    degre = value;
                  });
                },
              ),

              Text("Le degré choisi est ${degre.toStringAsFixed(0)}"),
            ],
          ),
        ),
      ),
    );
  }
}
