import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:msrc/splash/splash.dart';

void main() {
  runApp(MyApp());
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ' mSRC App',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'SanFrancisco',
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: ThemeData.light().textTheme.copyWith(
                bodyLarge: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )),
      ),
      home: const Splash(),
      routes: {},
    );
  }
}
