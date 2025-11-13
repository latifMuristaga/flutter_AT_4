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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("La valeur du compteur est : $compteur"),

              // --- BOUTON INCRÉMENTER ---
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    compteur++;
                  });
                },
                child: Text("Incrémenter"),
              ),

              SizedBox(height: 20),

              // --- ROW AVEC LES 3 BOUTONS ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // bouton -
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    child: Text("-"),
                  ),

                  SizedBox(width: 10),

                  // bouton reset
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    child: Text("Réinitialiser"),
                  ),

                  SizedBox(width: 10),

                  // bouton +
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
            ],
          ),
        ),
      ),
    );
  }
}
