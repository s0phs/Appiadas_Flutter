

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

//só escrever st para criar auto
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Appiadas", home: MyHomePage());
  }
}

//Stateful para poder ocorrer alteração
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final List<String> _jokes = [
    "Piada 1",
    "Piada 2",
    "Piada 3",
    "Piada 4"
  ];

  String _jokerSelected = "Aqui será exibida a piada";

  void _tellJoker() {
    setState(() { //para avisar o flutter que teve uma atribuição
      var numberSelected = Random().nextInt(_jokes.length);
      _jokerSelected = _jokes[numberSelected];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text("Appiadas")),
      body: Container(
        padding: EdgeInsets.all(16),//para aplicar um padding em todos os lados
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background_joker.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,//para centralizar verticalmente
          crossAxisAlignment: CrossAxisAlignment.center,//para centralizar horizontalmente
          children: [
            Text(
              _jokerSelected,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.orangeAccent
              ),
            ),

            SizedBox(height: 24,),//para espaçar o texto do botão

            //o botão precisa estar dentro de um SizedBox para mexer na largura
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _tellJoker, 
                child: Text("Nova piada"))),
          ],
        ),
      ),
    );
  }
}
