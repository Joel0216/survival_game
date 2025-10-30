// lib/game/main_game.dart - CÓDIGO COMPLETO Y CORREGIDO
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart'; // Importación para el manejo de teclado
import 'package:flame/camera.dart'; // Importación necesaria
import 'dart:math';
import 'components/player.dart';
import 'components/zombie.dart';

class SurvivalGame extends FlameGame with HasCollisionDetection, HasKeyboardHandlerComponents {
  late Player player; 
  final Vector2 initialMapSize = Vector2(512, 512); 
  final Random _rng = Random();

  final List<String> zombieTypes = ['Zombie_1', 'Zombie_2', 'Zombie_3', 'Zombie_4'];
  final int initialZombiesToSpawn = 8; 

  @override
  Future<void> onLoad() async {
    const double viewWidth = 800.0;
    const double viewHeight = 480.0;
    
    // FIX 1 & 2: Configuración de la resolución fija.
    // FixedSizeViewport requiere ancho y alto como argumentos posicionales.
    camera.viewport = FixedSizeViewport(viewWidth, viewHeight); 

    // FIX 3: Carga del SpriteComponent creando manualmente el Sprite
    final mapImage = await images.load('maps/ruins_preview.png');
    final ruinsMap = SpriteComponent(
      sprite: Sprite(mapImage),
      size: initialMapSize,
      position: Vector2.zero(),
      priority: 0, 
    );
    add(ruinsMap);
    
    // 3. Añadir el Jugador (Steve)
    player = Player(
      characterName: 'steve', 
      position: Vector2(initialMapSize.x / 2, initialMapSize.y / 2),
      size: Vector2(32, 32), 
      priority: 1, 
    );
    add(player);
    
    // 4. Spawn de zombis aleatorios
    spawnInitialZombies();

    // 5. Seguimiento de Cámara
    camera.follow(player);
  }

  void spawnInitialZombies() {
    for (int i = 0; i < initialZombiesToSpawn; i++) {
      final randomZombieType = zombieTypes[_rng.nextInt(zombieTypes.length)];
      final spawnPosition = _generateRandomSpawnPosition(minDistanceToCenter: 150.0);

      final zombie = Zombie(
        zombieType: randomZombieType,
        position: spawnPosition,
        priority: 1, 
      );
      add(zombie);
    }
  }

  Vector2 _generateRandomSpawnPosition({required double minDistanceToCenter}) {
    double x, y;
    Vector2 center = Vector2(initialMapSize.x / 2, initialMapSize.y / 2);
    
    do {
      x = _rng.nextDouble() * initialMapSize.x;
      y = _rng.nextDouble() * initialMapSize.y;
    } while (Vector2(x, y).distanceTo(center) < minDistanceToCenter); 
    
    return Vector2(x, y);
  }

  @override
  void update(double dt) {
    super.update(dt);
  }
}