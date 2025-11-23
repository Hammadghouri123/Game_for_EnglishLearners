import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50], // Soft background color
      appBar: AppBar(
        title: const Text(
          'English Learning Game',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white // Bold title
          ),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true, // Title is centered
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white, backgroundColor: Colors.deepPurple, // Text color
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            // Navigate to the Question Page when the button is pressed
            Navigator.pushNamed(context, '/question');
          },
          child: const Text(
            'Start Game',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
