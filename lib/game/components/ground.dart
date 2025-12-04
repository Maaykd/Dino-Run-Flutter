import 'package:flame/components.dart';
import '../dino_run_game.dart';

const String groundImageFile = 'ground.png';

class Ground extends PositionComponent with HasGameReference<DinoRunGame> {
  
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    
    final sprite = await game.loadSprite(groundImageFile);
    
    add(GroundBlock(sprite, 0));
    add(GroundBlock(sprite, game.size.x));
  }
}

class GroundBlock extends SpriteComponent with HasGameReference<DinoRunGame> {
  final double startX;
  
  GroundBlock(Sprite sprite, this.startX) : super(sprite: sprite);
  
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = Vector2(game.size.x, 50); 
    position = Vector2(startX, game.size.y - 50);
  }
  
  @override
  void update(double dt) {
    super.update(dt);
    
    if (!game.gameManager.isPlaying) return;
    
    //  Usa game.currentSpeed ---
    x -= game.currentSpeed * dt;
    
    if (x <= -width) {
      x += width * 2;
    }
  }
}