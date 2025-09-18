import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:question_answer/answer_buttoon.dart';
import 'package:question_answer/data/questions.dart';

class Answer_Screen extends StatefulWidget {
  const Answer_Screen({super.key, required this.onSelectedAnswer});
  final void Function(String answer) onSelectedAnswer;

  @override
  State<Answer_Screen> createState() => _Answer_ScreenState();
}

class _Answer_ScreenState extends State<Answer_Screen> {
  var indexValue = 0;
  void answerIndex(String selectedAnswer) {
    widget.onSelectedAnswer(selectedAnswer);
    setState(() {
      indexValue++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[indexValue];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              currentQuestion.text,
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            ...currentQuestion.ShuffledAnswers().map((answer) {
              return AnswerButton(
                text: answer,
                onTap: () {
                  answerIndex(answer);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
