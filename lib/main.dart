import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hungry/features/auth/views/login_view.dart';

import 'package:hungry/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        splashColor: Colors.transparent,
        scaffoldBackgroundColor: Colors.white
      ),
      debugShowCheckedModeBanner: false,
      title: 'Hungry App',
      home: SplashView(),
    );
  }
}

