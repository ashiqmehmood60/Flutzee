import 'package:flutter/material.dart';
import 'package:flutter_application_2/QuestionsScreen.dart';

import 'package:google_fonts/google_fonts.dart';

class Challenge extends StatefulWidget {
  const Challenge({super.key});

  @override
  State<Challenge> createState() => _ChallengeState();
}

class _ChallengeState extends State<Challenge> {
  void Selectedanswer(String answer) {}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 57, 10, 139),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 100),
            Center(
              child: Image(
                height: 320,
                image: AssetImage("assets/quizlogo.png"),
              ),
            ),
            SizedBox(height: 60),
            Text(
              " Learn Flutter the fun way ! ",
              style: GoogleFonts.lato(
                textStyle: TextStyle(color: Colors.white, fontSize: 25),
              ),
            ),
            SizedBox(height: 40),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => QuestionsScreen()),
                );
              },
              icon: Icon(Icons.arrow_forward_outlined),
              label: Text(
                "Start Quiz",
                style: GoogleFonts.lato(
                  textStyle: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
