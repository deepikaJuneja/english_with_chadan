import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NoCourse extends StatelessWidget {
  const NoCourse({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "English With Chandan",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        mainAxisAlignment: .start,
        children: [
          SizedBox(height: 100),

          Container(
            height: 400,
            width: double.infinity,
            child: Lottie.asset(
              "aesstes/Learning.json",
              height: 400,
              fit: BoxFit.fill,
            ),
          ),

          Text(
            "No Course Available",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
        ],
      ),
    );
  }
}

