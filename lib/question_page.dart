import 'package:flutter/material.dart';
import 'dart:math';

class QuestionPage extends StatefulWidget {
  const QuestionPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _QuestionPageState createState() => _QuestionPageState();
}

class _QuestionPageState extends State<QuestionPage> {
  final List<String> questions = [
    'What is your favorite food, and why?',
    'What is the best gift you have ever received?',
    'If you could have any pet, what would it be?',
    'What do you like to do in your free time?',
    'If you could visit any country, where would you go?',
    'What is your biggest dream in life?',
    'What would you do if you found a magic lamp?',
    'What is your favorite holiday, and how do you celebrate it?',
    'If you could have a superpower, what would it be?',
    'What was your funniest or most embarrassing moment?',
    'What would you do if you became invisible for a day?',
    'If you could switch lives with someone for a day, who would it be?',
    'What is your favorite childhood memory?',
    'What would you do if you won a million dollars?',
    'If you could time travel, would you go to the past or future?',
    'What is the best advice you have ever received?',
    'If you could be any animal for a day, which one would you be?',
    'What is one thing you can\'t live without?',
    'What is your biggest fear?',
    'If you could meet a famous person, who would it be?',
    'What would your dream house look like?',
    'If you could create a new holiday, what would it be?',
    'What do you like most about yourself?',
    'If you had to eat only one food for the rest of your life, what would it be?',
    'What is the funniest joke you know?'
  ];

  String selectedQuestion = '';

  // Function to get random question from the list
  String getRandomQuestion() {
    final random = Random();
    return questions[random.nextInt(questions.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: const Text(
          'Random Question',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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
                'Press the button to get a random question!',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Text(
                selectedQuestion.isEmpty ? '' : selectedQuestion,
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
                    selectedQuestion = getRandomQuestion(); // Generate random question
                  });
                },
                child: const Text(
                  'Get Random Question',
                  style: TextStyle(fontSize: 18),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white, backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Navigate to the Age and Gender Page
                  Navigator.pushNamed(context, '/ageGender');
                },
                child: const Text(
                  'Next: Show Age and Gender',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
