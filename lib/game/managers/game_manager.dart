import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../dino_run_game.dart';

class GameManager extends Component with HasGameReference<DinoRunGame> {
  bool isPlaying = false;
  bool isGameOver = false;
  int score = 0;
  int highScore = 0;
  
  late TextComponent scoreText;
  late TextComponent highScoreText;
  late TextComponent gameOverText;
  late TextComponent instructionText;
  
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    // Placar
    scoreText = TextComponent(
      text: 'Score: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.black, // Texto preto
          fontSize: 24,
          fontWeight: FontWeight.bold,
          fontFamily: 'AudioWide', // Se tiver a fonte
        ),
      ),
    );

    // Posiciona no topo direito, mas com margem segura
    scoreText.anchor = Anchor.topRight;
    scoreText.position = Vector2(game.size.x - 30, 20); 
    game.add(scoreText);
    
    // Recorde
    highScoreText = TextComponent(
      text: 'Recorde: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    highScoreText.anchor = Anchor.topRight;
    highScoreText.position = Vector2(game.size.x - 30, 50);
    game.add(highScoreText);
    
    // Texto Game Over
    gameOverText = TextComponent(
      text: 'GAME OVER',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Color.fromARGB(255, 209, 43, 43),
          fontSize: 48,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    gameOverText.anchor = Anchor.center;
    gameOverText.position = game.size / 2;
    
    instructionText = TextComponent(
      text: 'Pressione espaço ou clique na tela',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Color.fromARGB(255, 80, 80, 80),
          fontSize: 24,
        ),
      ),
    );
    instructionText.anchor = Anchor.center;
    instructionText.position = game.size / 2 + Vector2(0, 50);
    game.add(instructionText);
  }
  
  void startGame() {
    isPlaying = true;
    isGameOver = false;
    
    if (instructionText.parent != null) instructionText.removeFromParent();
    if (gameOverText.parent != null) gameOverText.removeFromParent();
    
    score = 0;
    scoreText.text = 'Score: 0';
  }
  
  void gameOver() {
    isPlaying = false;
    isGameOver = true;
    
    if (score > highScore) {
      highScore = score;
      highScoreText.text = 'High: $highScore';
    }
    
    if (gameOverText.parent == null) game.add(gameOverText);
    if (instructionText.parent == null) {
      instructionText.text = 'Pressione para Reiniciar';
      game.add(instructionText);
    }
  }
  
  void incrementScore() {
    if (isPlaying) {
      score++;
      scoreText.text = 'Score: $score';
    }
  }
  
  void reset() {
    score = 0;
    scoreText.text = 'Score: 0';
    isPlaying = true; 
    isGameOver = false;
    
    if (gameOverText.parent != null) gameOverText.removeFromParent();
    if (instructionText.parent != null) instructionText.removeFromParent();
  }
}