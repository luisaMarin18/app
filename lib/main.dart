import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alertas Sonoras',
      theme: ThemeData(
        brightness: Brightness.light, // Fondo claro
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        fontFamily: 'Roboto',
      ),
      home: const MyHomePage(title: 'ALERTAS SONORAS'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  final List<Map<String, dynamic>> emergencySounds = [
    {
      'label': '🚨 Alerta General',
      'file': 'alerta_general.mp3',
      'color': Colors.pinkAccent,
    },
    {
      'label': '🩺 Emergencia Médica',
      'file': 'emergencia_medica.mp3',
      'color': Colors.lightBlue,
    },
    {
      'label': '🔥 Incendio',
      'file': 'incendio.mp3',
      'color': Colors.deepOrange,
    },
    {'label': '⚠️ Caída', 'file': 'caida.mp3', 'color': Colors.green},
  ];

  void _playSound(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50], // Fondo sólido claro
      body: Column(
        children: [
          const SizedBox(height: 50),

          // Título llamativo
          Text(
            widget.title,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple[800],
              shadows: const [
                Shadow(
                  blurRadius: 4.0,
                  color: Colors.purple,
                  offset: Offset(2.0, 2.0),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          const Text(
            'Presiona un botón de emergencia:',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          // Botones en lista
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: emergencySounds.length,
              itemBuilder: (context, index) {
                final sound = emergencySounds[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 60),
                      backgroundColor: sound['color'],
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.volume_up, size: 30),
                    label: Text(sound['label']),
                    onPressed: () => _playSound(sound['file']),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
