// lib/game/components/zombie.dart - CÓDIGO COMPLETO Y CORREGIDO
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import '../main_game.dart';
import 'player.dart';

enum ZombieState { idle, walk, attack, hurt, dead }

class Zombie extends SpriteAnimationGroupComponent<ZombieState> 
    with HasGameReference<SurvivalGame> {
  
  final String zombieType; 
  final double _speed = 50.0; 
  late Player _target; 
  
  Zombie({
    required this.zombieType,
    required Vector2 position,
    int? priority, // Añadido para el constructor
  }) : super(position: position, size: Vector2(40, 48), priority: priority); 

  @override
  Future<void> onLoad() async {
    final walkSpriteSheet = await game.images.load('zombies/$zombieType/Walk.png');
    final walkAnimation = SpriteAnimation.fromFrameData(
      walkSpriteSheet,
      SpriteAnimationData.sequenced(
        amount: 10, 
        stepTime: 0.1,
        textureSize: Vector2(40, 48), 
      ),
    );

    final idleSpriteSheet = await game.images.load('zombies/$zombieType/Idle.png');
    final idleAnimation = SpriteAnimation.fromFrameData(
        idleSpriteSheet,
        SpriteAnimationData.sequenced(
          amount: 6, 
          stepTime: 0.1,
          textureSize: Vector2(40, 48),
        ),
    );

    animations = {
      ZombieState.walk: walkAnimation,
      ZombieState.idle: idleAnimation, 
      ZombieState.attack: walkAnimation, 
      ZombieState.hurt: idleAnimation,
      ZombieState.dead: idleAnimation,
    };
    current = ZombieState.walk;
    anchor = Anchor.center;
    
    _target = game.player; 
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (current != ZombieState.dead) {
      final directionToPlayer = (_target.position - position);
      
      if (directionToPlayer.length < 30) { 
        current = ZombieState.attack; 
        return;
      }
      
      final direction = directionToPlayer.normalized();
      position.add(direction * _speed * dt);
      current = ZombieState.walk;
      
      if (direction.x > 0 && isFlippedHorizontally) {
        flipHorizontally(); 
      } 
      else if (direction.x < 0 && !isFlippedHorizontally) {
        flipHorizontally();
      }
    }
  }
}