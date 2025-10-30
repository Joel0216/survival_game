// lib/game/components/controls.dart - CÓDIGO COMPLETO Y REEMPLAZO
import 'package:flutter/material.dart';
import 'package:flame/components.dart';
import '../main_game.dart';
import 'player.dart';

class ControlsHud extends StatelessWidget {
  final SurvivalGame game;
  final String characterName;

  const ControlsHud({
    required this.game,
    required this.characterName,
    super.key,
  });

  // Botón de acción genérico
  Widget _buildActionButton({
    required String imagePath,
    required GestureTapCallback onTap,
    required GestureTapCallback? onRelease,
    required double size,
  }) {
    return GestureDetector(
      onTapDown: (_) => onTap(),
      onTapUp: (_) => onRelease?.call(),
      onTapCancel: () => onRelease?.call(),
      child: Image.asset(
        imagePath,
        width: size,
        height: size,
        filterQuality: FilterQuality.none, 
      ),
    );
  }

  // Joystick Rotatorio de Arrastre para Movimiento
  Widget _buildRotaryJoystick() {
    const double outerRingSize = 150.0;
    const double knobSize = 40.0;
    const double maxRadius = (outerRingSize / 2) - (knobSize / 2);

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        Vector2 knobOffset = Vector2.zero();
        
        void onDrag(DragUpdateDetails details) {
          knobOffset.x += details.delta.dx;
          knobOffset.y += details.delta.dy;

          if (knobOffset.length > maxRadius) {
            knobOffset = knobOffset.normalized() * maxRadius;
          }
          
          Vector2 movementDirection = knobOffset.normalized();
          game.player.move(movementDirection);

          setState(() {}); 
        }
        
        void onDragEnd() {
          knobOffset = Vector2.zero();
          game.player.move(Vector2.zero());
          setState(() {}); 
        }
        
        // El GestureDetector maneja el arrastre para el joystick
        return GestureDetector(
          onPanUpdate: onDrag,
          onPanEnd: (_) => onDragEnd(),
          onPanCancel: () => onDragEnd(),
          child: Container(
            width: outerRingSize,
            height: outerRingSize,
            decoration: const BoxDecoration(
              // Usando el asset del D-Pad como fondo
              image: DecorationImage(
                image: AssetImage('assets/images/hud/dpad_movement.png'),
                filterQuality: FilterQuality.none
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              // El Knob que se mueve
              child: Transform.translate(
                offset: Offset(knobOffset.x, knobOffset.y),
                child: Container(
                  width: knobSize,
                  height: knobSize,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7), 
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const double actionButtonSize = 80.0;
    const double playerIconSize = 60.0;
    
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // **1. Esquina Inferior Izquierda (Personaje + Joystick)**
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Icono del Personaje seleccionado (esquina inferior izquierda)
                Image.asset(
                  'assets/images/characters/steve.png', 
                  height: playerIconSize, 
                  filterQuality: FilterQuality.none,
                ),
                const SizedBox(width: 15),
                // Joystick Rotatorio (Movimiento)
                _buildRotaryJoystick(),
              ],
            ),
            
            // **2. Controles de Acción (Correr y Atacar)**
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Botón SPRINT (Correr)
                _buildActionButton(
                  imagePath: 'assets/images/hud/sprint_button.png', 
                  size: actionButtonSize,
                  onTap: () => game.player.setRun(true),
                  onRelease: () => game.player.setRun(false),
                ),
                const SizedBox(height: 10),
                // Botón ATTACK (Ataque/Golpe)
                _buildActionButton(
                  imagePath: 'assets/images/hud/attack_button.png',
                  size: actionButtonSize,
                  onTap: () => game.player.performAttack(),
                  onRelease: null, 
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}