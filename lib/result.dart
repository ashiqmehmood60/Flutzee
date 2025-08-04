import 'package:flutter/material.dart';
import 'package:flutter_application_2/QuestionsScreen.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget {
  final int total;
  final int correct;

  const ResultScreen({super.key, required this.total, required this.correct});

  @override
  Widget build(BuildContext context) {
    final double percent = total > 0 ? correct / total * 100 : 0;
    final String percentage = percent.toStringAsFixed(1);
    final bool passed = percent >= 60.0; // >=60% is thumb up

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 48, 4, 126),
        title: const Text(
          'Quiz Result',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(color: Color.fromARGB(255, 48, 4, 126)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (passed)
              Icon(Icons.thumb_up, size: 80, color: Colors.greenAccent)
            else
              Icon(Icons.thumb_down, size: 80, color: Colors.redAccent),
            const SizedBox(height: 16),
            Text(
              passed ? 'Good job!' : 'Needs improvement',
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  color: passed ? Colors.greenAccent : Colors.redAccent,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'You scored',
              style: GoogleFonts.lato(
                textStyle: const TextStyle(color: Colors.white70, fontSize: 20),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$correct / $total',
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  color: Colors.amber,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$percentage%',
              style: GoogleFonts.lato(
                textStyle: const TextStyle(color: Colors.white, fontSize: 28),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const QuestionsScreen()),
                  (route) => false,
                );
              },
              child: const Text('Retake Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
