import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({super.key, required this.text, required this.onTap});
  final String text;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(
          255,
          47,
          9,
          90,
        ), // button background color
        foregroundColor: Colors.white, // text (and icon) color
        shadowColor: Colors.black, // shadow color
        elevation: 5, // shadow elevation
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40), // rounded corners
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      ),
      onPressed: onTap,
      child: Text(text),
    );
  }
}
