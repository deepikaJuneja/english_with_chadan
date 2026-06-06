import 'package:flutter/material.dart';

class AnswerScreen extends StatelessWidget {
  const AnswerScreen({
    super.key,

    required this.valueListQuestion,
    required this.valueListAnswer,
    required this.valueBool,
  });

  final String valueListQuestion;
  final String valueListAnswer;
  final String whatsAppNumberString =
      "If these solutions don\'t resolve your issue. please message us on WhatsApp : +91 8221859558";
  final bool valueBool;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: 100,
        leading: Row(
          children: [
            SizedBox(width: 10),
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back),
            ),
            SizedBox(width: 10),
            Text(
              "FAQs",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        toolbarHeight: 60,

        backgroundColor: Colors.grey.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),

            Text(
              valueListQuestion,

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              valueListAnswer,
              style: TextStyle(fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 40),
            valueBool == true
                ? Text("", style: TextStyle(fontWeight: FontWeight.w400))
                : RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Note : ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),

                        TextSpan(
                          text: whatsAppNumberString,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

