import 'package:flutter/material.dart';
import 'package:another_flushbar/flushbar.dart';

class FlushBaar {
  static void flusBaar({
    required String Message,
    Color color = Colors.red,
    required BuildContext context,
  }) {
    Flushbar(
      flushbarPosition: FlushbarPosition.TOP,
      margin: EdgeInsets.all(10),
      duration: Duration(seconds: 2),

      borderRadius: BorderRadius.circular(10),
      backgroundColor: color,
      messageText: Text(
        Message,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    )..show(context);
  }
}
