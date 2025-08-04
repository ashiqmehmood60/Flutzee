class Questions {
  const Questions(this.text, this.answers, this.correctAnswer);
  final String text;
  final List<String> answers;
  final String correctAnswer;

  List<String> getshuffled() {
    final getshuffledanswers = List.of(answers);
    getshuffledanswers.shuffle();
    return getshuffledanswers;
  }
}
