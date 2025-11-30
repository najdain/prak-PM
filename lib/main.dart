import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:prak_pm/screen/login.dart';
import 'package:prak_pm/screen/profile.dart';
import 'package:prak_pm/screen/navbar.dart';
import 'package:prak_pm/screen/splash.dart';

import 'firebase_options.dart';

Future <void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xff009421),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const SplashScreen()
    );
  }
}
