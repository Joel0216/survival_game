// lib/game/components/player.dart - CÓDIGO COMPLETO Y CORREGIDO
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/services.dart';
import '../main_game.dart';

enum PlayerState { idle, walk, run, attack, hurt, dead }

class Player extends SpriteAnimationGroupComponent<PlayerState> 
    with HasGameReference<SurvivalGame>, KeyboardHandler {
  
  final String characterName;
  double _baseSpeed = 100.0; 
  double _runSpeedMultiplier = 2.0;
  Vector2 _lastDirection = Vector2.zero();
  bool isRunning = false;
  
  Player({
    required this.characterName,
    required Vector2 position,
    required Vector2 size,
    int? priority, 
  }) : super(position: position, size: size, priority: priority); 

  @override
  Future<void> onLoad() async {
    final steveSpriteSheet = await game.images.load('characters/steve.png');
    
    final idleAnimation = SpriteAnimation.fromFrameData(
        steveSpriteSheet,
        SpriteAnimationData.sequenced(
          amount: 1, 
          stepTime: 0.1,
          textureSize: Vector2(32, 32), 
        ),
    );
    
    final placeholderAnimation = idleAnimation;

    animations = {
      PlayerState.idle: idleAnimation,
      PlayerState.walk: placeholderAnimation,
      PlayerState.run: placeholderAnimation,
      PlayerState.attack: placeholderAnimation,
      PlayerState.hurt: placeholderAnimation,
      PlayerState.dead: placeholderAnimation,
    };
    current = PlayerState.idle;
    anchor = Anchor.center;
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    final currentSpeed = isRunning ? _baseSpeed * _runSpeedMultiplier : _baseSpeed;
    
    position.add(_lastDirection * currentSpeed * dt);
    
    if (current != PlayerState.attack) {
      if (_lastDirection.isZero()) {
        current = PlayerState.idle;
      } else {
        current = isRunning ? PlayerState.run : PlayerState.walk;
        
        if (_lastDirection.x < 0 && !isFlippedHorizontally) {
          flipHorizontally(); 
        } 
        else if (_lastDirection.x > 0 && isFlippedHorizontally) {
          flipHorizontally(); 
        }
      }
    }
  }

  // CORREGIDO: Usando KeyEvent en la firma
  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) { 
    _lastDirection.x = 0;
    _lastDirection.y = 0;
    
    isRunning = keysPressed.contains(LogicalKeyboardKey.shiftLeft) || 
                keysPressed.contains(LogicalKeyboardKey.shiftRight);
                
    if (keysPressed.contains(LogicalKeyboardKey.keyA)) _lastDirection.x = -1;
    if (keysPressed.contains(LogicalKeyboardKey.keyD)) _lastDirection.x = 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyW)) _lastDirection.y = -1;
    if (keysPressed.contains(LogicalKeyboardKey.keyS)) _lastDirection.y = 1;

    _lastDirection = _lastDirection.normalized();
    
    if (event is KeyDownEvent && keysPressed.contains(LogicalKeyboardKey.space)) { 
        performAttack();
    }

    return true; 
  }
  
  void move(Vector2 direction) {
    _lastDirection = direction.normalized();
    
    if (_lastDirection.isZero()) {
        isRunning = false;
    }
  }
  
  void setRun(bool run) {
    isRunning = run;
  }
  
  void performAttack() {
    if (current != PlayerState.attack && current != PlayerState.dead) {
      current = PlayerState.attack;
      Future.delayed(const Duration(milliseconds: 300), () {
        if (current == PlayerState.attack) current = PlayerState.idle;
      });
    }
  }
}