import 'package:flutter/material.dart';
import 'dart:math';

class AgeGenderPage extends StatefulWidget {
  const AgeGenderPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AgeGenderPageState createState() => _AgeGenderPageState();
}

class _AgeGenderPageState extends State<AgeGenderPage> {
  final List<String> ageAndGender = [
    'A 5-year-old boy',
    'A 5-year-old girl',
    'A 10-year-old boy',
    'A 10-year-old girl',
    'A 15-year-old boy',
    'A 15-year-old girl',
    'A 20-year-old young man',
    'A 20-year-old young woman',
    'A 30-year-old businessman',
    'A 30-year-old businesswoman',
    'A 40-year-old father of three kids',
    'A 40-year-old mother of three kids',
    'A 50-year-old grandfather',
    'A 50-year-old grandmother',
    'A 60-year-old retired man',
    'A 60-year-old retired woman',
    'A 70-year-old man who loves gardening',
    'A 70-year-old woman who loves reading',
    'An 80-year-old grandpa who loves telling stories',
    'An 80-year-old grandma who loves baking',
    'A famous movie actor (any age, any gender)',
    'A superhero (any age, any gender)',
    'A king from the past',
    'A queen from the past',
    'A robot from the future'
  ];

  String selectedAgeAndGender = '';

  // Function to get random age and gender from the list
  String getRandomAgeAndGender() {
    final random = Random();
    return ageAndGender[random.nextInt(ageAndGender.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text(
          'Random Age and Gender',
          style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Press the button to get a random age and gender!',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                selectedAgeAndGender.isEmpty ? '' : selectedAgeAndGender,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    selectedAgeAndGender = getRandomAgeAndGender(); // Generate random age/gender
                  });
                },
                child: const Center(
                  child: Text(
                    'Get Random Age and Gender',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
