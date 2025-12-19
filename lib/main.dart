import 'package:flutter/material.dart';
import 'package:netflixkimit/presentation/screen/splash_screen.dart';

import 'presentation/screen/detail_screen.dart';
import 'presentation/screen/home_screen.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home:SplashScreen(),
    );
  }
}