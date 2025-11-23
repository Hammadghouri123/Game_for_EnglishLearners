import 'package:flutter/material.dart';
import 'home_page.dart';
import 'question_page.dart';
import 'age_gender_page.dart';

void main() {
     runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Learning Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/question': (context) => const QuestionPage(),
        '/ageGender': (context) => const AgeGenderPage(),
      },
    );
  }
}


