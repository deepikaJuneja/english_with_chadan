import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthHeadingText extends StatelessWidget {
  final String textString;
  const AuthHeadingText({super.key, required this.textString});

  @override
  Widget build(BuildContext context) {
    return Text(
      textString,
      style: GoogleFonts.poppins(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: Colors.black,
      ),
    );
  }
}

class AuthParaGraphText extends StatelessWidget {
  final String textString;
  const AuthParaGraphText({super.key, required this.textString});

  @override
  Widget build(BuildContext context) {
    return Text(
      textString,
      style: GoogleFonts.abhayaLibre(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: Colors.grey,
      ),
    );
  }
}
