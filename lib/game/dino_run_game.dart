import 'dart:math';
import 'dart:ui';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'components/dino.dart';
import 'components/ground.dart';
import 'components/cactus.dart';
import 'managers/game_manager.dart';

class DinoRunGame extends FlameGame with TapCallbacks, KeyboardEvents, HasCollisionDetection {
  late Dino dino;
  late Ground ground;
  late GameManager gameManager;
  
  final Random _random = Random();

  double obstacleTimer = 0;
  double nextSpawnSeconds = 0;
  
  //  Velocidade dinâmica 
  // Começa em 500 e vai aumentando
  double currentSpeed = 500;
  // Limite máximo para não ficar impossível
  final double maxSpeed = 1200; 
  // Velocidade inicial para resetar depois
  final double startSpeed = 500;

  @override
  Color backgroundColor() => const Color(0xFFFFFFFF);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    gameManager = GameManager();
    add(gameManager);
    
    ground = Ground();
    add(ground);
    
    dino = Dino();
    add(dino);
    
    _setNextSpawn();
  }
  
  @override
  void update(double dt) {
    super.update(dt);
    
    if (gameManager.isPlaying) {
      // --- LÓGICA DE ACELERAÇÃO ---
      // A cada ponto, aumenta 10 na velocidade até chegar no máximo
      // Ex: 10 pontos = 600 velocidade, 50 pontos = 1000 velocidade
      if (currentSpeed < maxSpeed) {
        currentSpeed = startSpeed + (gameManager.score * 10);
      }

      obstacleTimer += dt;
      
      if (obstacleTimer >= nextSpawnSeconds) {
        obstacleTimer = 0;
        
        // Chance de 30% de cacto duplo
        if (_random.nextDouble() < 0.3) {
          add(Cactus());
          Future.delayed(const Duration(milliseconds: 250), () {
             if (gameManager.isPlaying) add(Cactus());
          });
        } else {
          add(Cactus());
        }
        
        _setNextSpawn();
      }
    }
  }

  void _setNextSpawn() {
    // --- LÓGICA DE DIFICULDADE NO TEMPO ---
    // Quanto maior o score, menor o intervalo entre cactos.
    // O fator de dificuldade aumenta 0.1 a cada 10 pontos.
    double difficulty = gameManager.score / 50; 
    
    // Intervalo mínimo cai de 1.5s até 0.6s (limite)
    double minTime = max(0.6, 1.5 - difficulty);
    
    // Intervalo máximo cai de 2.8s até 1.1s
    double maxTime = max(1.1, 2.8 - difficulty);
    
    nextSpawnSeconds = minTime + _random.nextDouble() * (maxTime - minTime);
  }
  
  @override
  void onTapDown(TapDownEvent event) {
    onInput();
  }
  
  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    final isSpace = keysPressed.contains(LogicalKeyboardKey.space);
    final isArrowUp = keysPressed.contains(LogicalKeyboardKey.arrowUp);
    
    if (event is KeyDownEvent && (isSpace || isArrowUp)) {
      onInput();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void onInput() {
    if (gameManager.isGameOver) {
      resetGame();
    } else if (!gameManager.isPlaying) {
      gameManager.startGame();
    } else {
      dino.jump();
    }
  }
  
  void resetGame() {
    children.whereType<Cactus>().forEach((cactus) => cactus.removeFromParent());
    dino.reset();
    gameManager.reset();
    
    // Reseta a velocidade e timers
    currentSpeed = startSpeed;
    obstacleTimer = 0;
    _setNextSpawn();
  }
  
  void gameOver() {
    gameManager.gameOver();
  }
}