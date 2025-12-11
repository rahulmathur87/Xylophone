import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: SafeArea(child: XylophoneApp())),
    ),
  );
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    void playSound(int soundNumber) {
      final player = AudioPlayer();
      player.play(AssetSource('note$soundNumber.wav'));
    }

    Expanded buildKey(int soundNumber, Color color) {
      return Expanded(
        child: TextButton(
          onPressed: () {
            playSound(soundNumber);
          },
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          child: Container(color: color),
        ),
      );
    }

    return Column(
      children: [
        buildKey(1, Colors.red),
        buildKey(2, Colors.orange ),
        buildKey(3, Colors.yellow),
        buildKey(4, Colors.green),
        buildKey(5, Colors.teal),
        buildKey(6, Colors.blue),
        buildKey(7, Colors.purple),
      ],
    );
  }
}
