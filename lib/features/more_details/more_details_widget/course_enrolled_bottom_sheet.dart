import 'package:chadanenglish/core/constants/app_spacing.dart';

import 'package:chadanenglish/features/home/home_view.dart';
import 'package:flutter/material.dart';

void courseEnrolledBottomSheet({
  required BuildContext context,
  required String courseName,
  required String expiryDate,
}) async {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      return SizedBox(
        height: 200,
        width: double.infinity,

        child: Column(
          children: [
            SizedBox(height: AppSpacing.xs),
            Text(
              "Already Enrolled",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: AppSpacing.xs),

            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "You still have access to this course.",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSpacing.xs),

            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Valid until :  $expiryDate",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(screenIndex: 1),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  child: Text(
                    "Go to Course Library",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
    ),
  );
}
