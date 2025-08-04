import 'package:flutter/material.dart';

class Answers extends StatefulWidget {
  const Answers({super.key, required this.anwers, required this.onTap});
  final String anwers;
  final void Function() onTap;
  @override
  State<Answers> createState() => _AnswersState();
}

class _AnswersState extends State<Answers> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(),
      onPressed: () {
        print("its tapped");
        widget.onTap();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Text(
          textAlign: TextAlign.center,
          widget.anwers,
          style: TextStyle(color: Colors.black, fontSize: 19),
        ),
      ),
    );
  }
}
