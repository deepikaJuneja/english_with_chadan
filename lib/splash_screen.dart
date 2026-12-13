import 'dart:async';
import 'dart:math';
import 'package:chadanenglish/routes/route_name.dart';

import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import 'core/constants/app_images.dart';
import 'core/services/local_service/shared_pref/user_id_pref.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? animationController;
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    animationController!.repeat();

    Timer(Duration(milliseconds: 700), () async {
      String? data = await UserIdPref.getData();

      if (data != null && data.isNotEmpty) {
        await Purchases.logIn(data);
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, RouteName.homeRoute);
      } else {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, RouteName.logInRoute);
      }
    });
  }

  @override
  void dispose() {
    animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isTablet = screenWidth > 600;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SizedBox(
          width: isTablet ? 550.0 : 340.0,
          height: double.infinity,
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Image.asset(
                    AppImages.splashLogo,
                    width: double.infinity,
                  ),
                ),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 100,
                  child: Column(
                    children: [
                      AnimatedBuilder(
                        animation: animationController!,
                        builder: (context, child) {
                          return Transform.rotate(
                            angle: animationController!.value * (2 * pi),

                            child: Icon(
                              Icons.star,
                              size: 35,
                              color: Colors.black,
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Loading...",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


