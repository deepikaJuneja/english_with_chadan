import 'package:chadanenglish/routes/route_name.dart';
import 'package:flutter/material.dart';

class DialogWidget extends StatelessWidget {

  const DialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  AlertDialog(

      title: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Icon(Icons.check_box_rounded, color: Colors.green),
           SizedBox(width: 5),
           Text(
            "Send Successful",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      content: const Text(
        "If you don't see the email in your inbox, please check your spam or junk folder",
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteName.logInRoute);
          },
          child: const Text(
            "Ok",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

