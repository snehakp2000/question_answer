class QuizAnswers {
  const QuizAnswers(this.text, this.answers);
  final String text;
  final List<String> answers;
  List<String> ShuffledAnswers() {
    final ShuffledList = List.of(answers);
    ShuffledList.shuffle();
    return ShuffledList;
  }
}
