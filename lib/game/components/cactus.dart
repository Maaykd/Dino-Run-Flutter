import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import '../dino_run_game.dart';

class Cactus extends SpriteComponent with HasGameReference<DinoRunGame> {
  static const double cactusWidth = 50;
  static const double cactusHeight = 100;

  Cactus() : super(size: Vector2(cactusWidth, cactusHeight));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await game.loadSprite('cactus.png');

    position = Vector2(
      game.size.x + cactusWidth,
      game.size.y - 30 - cactusHeight,
    );

    add(RectangleHitbox(
      size: Vector2(cactusWidth * 0.8, cactusHeight * 0.9),
      position: Vector2(cactusWidth * 0.1, cactusHeight * 0.05),
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!game.gameManager.isPlaying) return;

    //  Usa game.currentSpeed ---
    position.x -= game.currentSpeed * dt;

    if (position.x < -cactusWidth) {
      removeFromParent();
      game.gameManager.incrementScore();
    }
  }
}