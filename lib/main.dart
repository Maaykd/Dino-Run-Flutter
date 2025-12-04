import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'game/dino_run_game.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dino Run',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'AudioWide',
        primarySwatch: Colors.blue,
        // Cor de fundo da PÁGINA (fora do jogo)
        scaffoldBackgroundColor: const Color.fromARGB(255, 5, 5, 5), 
      ),
      home: Scaffold(
        body: Center(
          // Container que define o tamanho e a cor da área do jogo
          child: Container(
            width: 800, // Largura fixa (comprida)
            height: 400, // Altura fixa
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255), 
              border: Border.all(color: const Color.fromARGB(255, 214, 214, 214), width: 2), 
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 12, 12, 12).withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            // ClipRect impede que o desenho saia de dentro da borda
            child: ClipRect(
              child: GameWidget(game: DinoRunGame()),
            ),
          ),
        ),
      ),
    );
  }
}