import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  final String childText;
  final VoidCallback onPressed;
  const AuthButton({
    super.key,
    required this.childText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size.width;
    final isTab = screenSize > 600;
    return SizedBox(
      height: 50,
      width: isTab?800:double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.yellow.shade400,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(childText, style: TextStyle(fontSize: 20)),
      ),
    );
  }
}

