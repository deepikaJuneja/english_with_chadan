import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AuthTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String labelText;
  final FocusNode textFieldFocusNode;

  const AuthTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    required this.textFieldFocusNode,
  });

  @override
  Widget build(BuildContext context) {
    final screensize = MediaQuery.of(context).size.width;
    final isTab = screensize > 600;
    return SizedBox(
      height: 50,
      width: isTab ? 800: double.infinity,
      child: TextField(
        controller: textEditingController,
        autofocus: false,
        cursorColor: Colors.black,
        focusNode: textFieldFocusNode,

        style: GoogleFonts.inter(fontSize: 16, color: Colors.black),

        decoration: InputDecoration(
          labelText: labelText,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),

          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
