import 'package:flutter/material.dart';
import 'package:flutter_application_2/answers.dart';
import 'package:flutter_application_2/result.dart';
import 'data/Quizquestions.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsscreenState();
}

class _QuestionsscreenState extends State<QuestionsScreen> {
  int activeQuestion = 1;
  int questionIndex = 0;

  // for comparison later
  final List<String> selectedAnswers = [];
  late final List<String> correctAnswers;

  @override
  void initState() {
    super.initState();
    correctAnswers = questions.map((q) => q.correctAnswer).toList();
  }

  void tapped(String selectedAnswer) {
    selectedAnswers.add(selectedAnswer);

    if (questionIndex + 1 >= questions.length) {
      // quiz finished, compute score
      int score = 0;
      for (int i = 0; i < correctAnswers.length; i++) {
        if (i < selectedAnswers.length &&
            selectedAnswers[i] == correctAnswers[i]) {
          score++;
        }
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(total: questions.length, correct: score),
        ),
      );
      return;
    }

    setState(() {
      questionIndex++;
      activeQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[questionIndex];

    return SizedBox(
      width: double.infinity,
      child: Container(
        decoration: const BoxDecoration(color: Color.fromARGB(255, 48, 4, 126)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  "Question # $activeQuestion",
                  style: const TextStyle(
                    color: Colors.amber,
                    fontSize: 25,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              const SizedBox(height: 100),
              Center(
                child: Text(
                  textAlign: TextAlign.center,
                  currentQuestion.text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ...currentQuestion.getshuffled().map((answer) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Answers(
                    anwers: answer,
                    onTap: () {
                      tapped(answer);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
