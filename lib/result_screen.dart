import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:question_answer/data/questions.dart';
import 'package:question_answer/question_summary.dart';

class resultScreen extends StatelessWidget {
  const resultScreen({super.key, required this.selectedAnswers});
  final List<String> selectedAnswers;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (int i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': selectedAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final totalNumOfQuestions = questions.length;
    final correctAnswered = summaryData.where((data) {
      return data['correct_answer'] == data['user_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          children: [
            Text(
              style: GoogleFonts.lato(color: Colors.white, fontSize: 26),
              'You Answered $correctAnswered out of $totalNumOfQuestions Questions',
            ),
            const SizedBox(height: 30),
            QuestionSummary(summaryData),
          ],
        ),
      ),
    );
  }
}
