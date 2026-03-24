import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Colors.white,
      body: SoundBoardPage(),
    ),
  ));
}

class SoundBoardPage extends StatefulWidget {
  const SoundBoardPage({super.key});

  @override
  State<SoundBoardPage> createState() => _SoundBoardPageState();
}

class _SoundBoardPageState extends State<SoundBoardPage> {

  void playSound(int soundNumber) async {
    final player = AudioPlayer();
    await player.play(AssetSource('sounds/note$soundNumber.mp3'));
  }

  Widget buildKey({required Color color, required int soundNumber}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: const BorderSide(color: Colors.black87, width: 2.0),
        ),
        elevation: 0,
      ),
      onPressed: () {
        playSound(soundNumber);
      },
      child: const SizedBox.shrink(),
    );
  }

  @override
  Widget build(BuildContext context) {

    final List<Color> buttonColors = [
      Colors.greenAccent, Colors.lightGreen.shade200, Colors.lightGreen.shade100, 
      Colors.orange.shade100, Colors.orange.shade200, Colors.orange,              
      Colors.redAccent, Colors.pink.shade200, Colors.pink.shade50,                
      Colors.lightBlue.shade100, Colors.lightBlue.shade300, Colors.blue,         
    ];

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 60.0), 

          const Text(
            'SOUND BORED',
            style: TextStyle(
              fontSize: 26.0,
              fontWeight: FontWeight.w500,
              letterSpacing: 2.0,
              color: Colors.black54,
            ),
          ),
          
          const SizedBox(height: 40.0), 

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: GridView.builder(
                itemCount: 12,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,        
                  crossAxisSpacing: 16.0,     
                  mainAxisSpacing: 16.0,     
                  childAspectRatio: 0.85,    
                ),
                itemBuilder: (context, index) {
                  return buildKey(
                    color: buttonColors[index],
                    soundNumber: index + 1, 
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}