// lib/main.dart - CÓDIGO COMPLETO
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flame/game.dart';
import 'game/main_game.dart';
import 'game/components/controls.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Forzar orientación horizontal para móvil
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTM Survival',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'DigitalDisco', // Puedes usar tu fuente si la añades a assets/fonts
      ),
      home: const IntroScreen(),
      debugShowCheckedModeBanner: false, 
    );
  }
}

// =======================================================
// PANTALLA 1: INTRO / INICIO (Simula el video)
// =======================================================
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fondo (simulando el ambiente de ciudad destruida y fuego del video)
          Image.asset(
            'assets/images/intro_background.jpg', 
            fit: BoxFit.cover,
            filterQuality: FilterQuality.none,
            errorBuilder: (context, error, stackTrace) => const Center(child: Text("Fondo Intro", style: TextStyle(color: Colors.white))),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Título del juego (como en el video)
                const Text(
                  'UTM SURVIVAL',
                  style: TextStyle(
                    fontSize: 64,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                    shadows: [
                      Shadow(blurRadius: 15, color: Colors.black, offset: Offset(0, 0))
                    ]
                  ),
                ),
                const SizedBox(height: 80),
                
                // Botón JUGAR
                ElevatedButton(
                  onPressed: () {
                    // Al darle a JUGAR, se va a la Selección de Personaje (como solicitaste)
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const CharacterSelectionScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                    backgroundColor: Colors.red.shade800,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('JUGAR'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// PANTALLA 2: SELECCIÓN DE PERSONAJE (20 slots)
// =======================================================
class CharacterSelectionScreen extends StatefulWidget {
  const CharacterSelectionScreen({super.key});
  
  @override
  State<CharacterSelectionScreen> createState() => _CharacterSelectionScreenState();
}

class _CharacterSelectionScreenState extends State<CharacterSelectionScreen> {
  // Lista de 20 personajes (el primero es Steve, los demás son placeholders)
  final List<String> characters = List.generate(20, (index) => index == 0 ? 'steve' : 'mystery_${index + 1}');
  String _selectedCharacter = 'steve'; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selección de Personaje (20 slots)'),
        automaticallyImplyLeading: false, // Quitar la flecha de regreso
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5, // 5 columnas (como en tu ejemplo)
                childAspectRatio: 1.0,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final charName = characters[index];
                final isSelected = charName == _selectedCharacter;
                
                // Usar el sprite de Steve para el slot 1, y un placeholder para los demás
                String imagePath = charName == 'steve' ? 'assets/images/characters/steve.png' : 'assets/images/mystery_icon.png';
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCharacter = charName;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.yellow.withOpacity(0.3) : Colors.grey.withOpacity(0.1),
                      border: Border.all(
                        color: isSelected ? Colors.yellowAccent : Colors.grey,
                        width: isSelected ? 4 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Usar el sprite real o el de placeholder
                        Image.asset(
                          'assets/images/characters/steve.png', // Usamos Steve para el ejemplo, asumiendo un solo archivo para el grid
                          height: 60,
                          width: 60,
                          filterQuality: FilterQuality.none,
                          errorBuilder: (context, error, stackTrace) => Text(charName, style: TextStyle(color: isSelected ? Colors.yellowAccent : Colors.white)),
                        ),
                        Text(
                          charName.toUpperCase(),
                          style: TextStyle(color: isSelected ? Colors.yellowAccent : Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Área de previsualización (esquina inferior izquierda) y botón de inicio
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.black,
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Personaje en la esquina inferior izquierda (previsualización)
                Row(
                  children: [
                    Image.asset(
                      'assets/images/characters/steve.png', 
                      height: 80,
                      filterQuality: FilterQuality.none,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('LISTO PARA LA LUCHA:', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        Text(
                          _selectedCharacter.toUpperCase(),
                          style: const TextStyle(color: Colors.yellowAccent, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
                
                // Botón de iniciar juego
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => GameScreen(characterName: _selectedCharacter),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    backgroundColor: Colors.red.shade600,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('INICIAR'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Pantalla de Contenedor del juego
class GameScreen extends StatelessWidget {
  final String characterName;
  const GameScreen({required this.characterName, super.key});

  @override
  Widget build(BuildContext context) {
    final game = SurvivalGame(); 
    
    return GameWidget(
      game: game,
      // Se superpone el HUD (ControlsHud) a la vista del juego
      overlayBuilderMap: {
        'gameControls': (BuildContext context, SurvivalGame game) {
          return ControlsHud(
            game: game, 
            characterName: characterName,
          );
        },
      },
      initialActiveOverlays: const ['gameControls'],
    );
  }
}