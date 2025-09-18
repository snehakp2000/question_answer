import 'package:flutter/material.dart';
import 'package:question_answer/answer_screen.dart';
import 'package:question_answer/data/questions.dart';
import 'package:question_answer/main_page.dart';
import 'package:question_answer/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  List<String> selectedAnswers = [];
  var activeScreen = "start_screen";

  void switchScreen() {
    setState(() {
      activeScreen = "answer_screen";
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results_screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = MainPage(switchScreen);
    if (activeScreen == 'answer_screen') {
      screenWidget = Answer_Screen(onSelectedAnswer: chooseAnswer);
    }
    if (activeScreen == 'results_screen') {
      screenWidget = resultScreen(selectedAnswers: selectedAnswers);
    }
    return MaterialApp(
      home: Scaffold(
        body: screenWidget,
        backgroundColor: const Color.fromARGB(255, 106, 26, 121),
      ),
    );
  }
}
