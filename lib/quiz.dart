import 'package:flutter/material.dart';
import 'package:question_answer/answer_screen.dart';
import 'package:question_answer/main_page.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  Widget? activeScreen;

  @override
  void initState() {
    activeScreen = MainPage(SwitchScreen);
    super.initState();
  }

  void SwitchScreen() {
    setState(() {
      activeScreen = const Answer_Screen();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: activeScreen,
        backgroundColor: const Color.fromARGB(255, 106, 26, 121),
      ),
    );
  }
}
