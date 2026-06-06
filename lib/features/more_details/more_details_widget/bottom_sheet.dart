import 'dart:async';
import 'package:chadanenglish/config/purchase_api.dart';
import 'package:chadanenglish/core/constants/app_spacing.dart';
import 'package:chadanenglish/core/utils/flushbaar.dart';
import 'package:chadanenglish/features/my_course/my_course_cubit/my_course_cubit.dart';
import 'package:chadanenglish/features/purchase_course/purchase_cubit.dart';
import 'package:chadanenglish/features/purchase_course/purchase_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../home/home_view.dart';

void customBottomSheet({
  required BuildContext context,
  required String offering,
  required String packageName,
  required String courseName,
}) async {
  var offer = await PurchaseApi.getOffer(offer: offering);
  final package = offer.getPackage(packageName);
  StoreProduct storeProduct = package!.storeProduct;
  String price = storeProduct.price.toString();

  showModalBottomSheet(
    context: context,
    builder: (context) {
      return BlocListener<PurchaseCubit, PurchaseState>(
        listener: (context, state) {
          if (state is PurchaseErrorState) {
            Navigator.pop(context);
            if (state.errorCode == PurchasesErrorCode.purchaseCancelledError) {
              FlushBaar.flusBaar(
                Message: "Payment Cancelled",
                context: context,
              );
            } else {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // 1. Icon & Title
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 50,
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            "Payment Issue",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),

                          // 2. Main Error Message
                          Text(
                            state.error.toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // 3. Reassurance Box (The "Don't Worry" part)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: const Text(
                              "Note: If your money was deducted but the course is not unlocked, please wait for 1 hour for the system to sync or contact customer support.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blueAccent,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 25),

                          // 4. Action Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors
                                    .black, // Ya aapka app ka primary color
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context); // Dialog close
                              },
                              child: const Text(
                                "Okay, Understood",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
          }

          if (state is PurchaseLoadingState) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return Container(
                  height: 100,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 10),
                      Text(
                        "processing...",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }

          if (state is PurchaseSuccessfulState) {

            Timer(Duration(seconds: 3), (){

              BlocProvider.of<MyCourseCubit>(context).refreshDataGet();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(screenIndex: 1 ),
                ),
              );
            });


          }
        },
        child: SizedBox(
          height: 200,
          width: double.infinity,

          child: Column(
            children: [
              SizedBox(height: AppSpacing.xs),
              Text(
                "Purchase Details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: AppSpacing.xs),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Course Name :  $courseName",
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
                      text: "Fees : ₹$price",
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
                      BlocProvider.of<PurchaseCubit>(
                        context,
                      ).purchaseData(package);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    child: Text(
                      "Confirm & Pay",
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
        ),
      );
    },
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
    ),
  );
}
