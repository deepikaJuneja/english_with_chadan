import 'package:chadanenglish/config/purchase_api.dart';
import 'package:chadanenglish/features/auth/auth_dependecy_injection.dart';
import 'package:chadanenglish/routes/route_name.dart';
import 'package:chadanenglish/routes/routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'config/firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PurchaseApi.initPlatformState();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return AuthDependencyInjection(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
         initialRoute:  RouteName.splashRoute,
         onGenerateRoute: Routes.generatedRoutes,
      ),
    );
  }
}

