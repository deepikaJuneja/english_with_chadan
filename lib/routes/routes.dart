import 'package:chadanenglish/features/auth/auth_view/forgot_screen.dart';
import 'package:chadanenglish/features/auth/auth_view/signup_screen.dart';
import 'package:chadanenglish/features/home/home_view.dart';
import 'package:chadanenglish/routes/route_name.dart';
import 'package:chadanenglish/splash_screen.dart';
import 'package:flutter/material.dart';
import '../features/auth/auth_view/login_screen.dart';

class Routes {
  static Route<dynamic> generatedRoutes(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case RouteName.logInRoute:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case RouteName.signUpRoute :
        return MaterialPageRoute(builder: (_) => SignUpScreen());
      case RouteName.homeRoute :
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case RouteName.forgetRoute :
        return MaterialPageRoute(builder: (_) => ForgotScreen());
      case RouteName.splashRoute :
        return MaterialPageRoute(builder: (_) => SplashScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text("No defined Routes"))),
        );
    }
  }
}

