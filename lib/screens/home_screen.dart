import 'package:flutter/material.dart';
import 'chat_screen.dart';

class HomeScreen extends StatelessWidget {
  final String weight;
  final String height;
  final String bodyType;
  final String dietType;

  const HomeScreen({super.key, 
    required this.weight,
    required this.height,
    required this.bodyType,
    required this.dietType,
  });

  Widget neonCard(String text, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [color.withOpacity(0.6), color.withOpacity(0.2)],
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.6),
              blurRadius: 20,
              spreadRadius: 2,
            )
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NutriSync ⚡")),
      body: Column(
        children: [
          Expanded(
            child: neonCard(
              "Meal Plans 🍱",
              Colors.cyanAccent,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      mode: "meal",
                      initialMessage:
                          "🔥 Let’s build your perfect diet plan!\n\nTell me your goal 👇",
                      weight: weight,
                      height: height,
                      bodyType: bodyType,
                      dietType: dietType,
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: neonCard(
              "Cheat Help 🍔",
              Colors.purpleAccent,
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      mode: "cheat",
                      initialMessage:
                          "😂 Haha no worries!\nLet’s fix your cheat meal 💪\n\nWhat did you eat?",
                      weight: weight,
                      height: height,
                      bodyType: bodyType,
                      dietType: dietType,
                    ),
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