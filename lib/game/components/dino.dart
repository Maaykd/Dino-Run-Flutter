import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import '../dino_run_game.dart';
import 'cactus.dart';

class Dino extends SpriteAnimationComponent with HasGameReference<DinoRunGame>, CollisionCallbacks {
  static const double dinoWidth = 88; 
  static const double dinoHeight = 94;
  static const double gravity = 1500; 
  static const double jumpSpeed = -700; 

  double velocityY = 0;
  bool isOnGround = true;

  // Variáveis para guardar as duas "animações"
  late SpriteAnimation runAnimation;
  late SpriteAnimation hitAnimation;

  Dino() : super(size: Vector2(dinoWidth, dinoHeight));

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // 1. Carrega as imagens
    final sprite1 = await game.loadSprite('dino.png');
    final sprite2 = await game.loadSprite('dino-run-0.png');
    final deadSprite = await game.loadSprite('dino-lose.png');

    // 2. Cria a animação de CORRIDA (2 quadros)
    runAnimation = SpriteAnimation.spriteList(
      [sprite1, sprite2],
      stepTime: 0.1,
      loop: true,
    );

    // 3. Cria a "animação" de BATIDA 
    hitAnimation = SpriteAnimation.spriteList(
      [deadSprite],
      stepTime: 1, // O tempo não importa pois não tem loop
      loop: false,
    );

    // Começa correndo
    animation = runAnimation;
    
    position = Vector2(50, game.size.y - 40 - dinoHeight);

    add(RectangleHitbox(
      size: Vector2(dinoWidth * 0.6, dinoHeight * 0.7),
      position: Vector2(dinoWidth * 0.2, dinoHeight * 0.15),
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!game.gameManager.isPlaying) return;

    velocityY += gravity * dt;
    position.y += velocityY * dt;

    final groundY = game.size.y - 40 - dinoHeight;
    
    if (position.y >= groundY) {
      position.y = groundY;
      velocityY = 0;
      isOnGround = true;
    } else {
      isOnGround = false;
    }
  }

  void jump() {
    if (isOnGround && game.gameManager.isPlaying) {
      velocityY = jumpSpeed;
      isOnGround = false;
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    
    if (other is Cactus && game.gameManager.isPlaying) {
      animation = hitAnimation;
      
      game.gameOver();
    }
  }

  void reset() {
    position.y = game.size.y - 40 - dinoHeight;
    velocityY = 0;
    isOnGround = true;
    
    // Volta para a animação de corrida
    animation = runAnimation;
  }
}