import 'dart:core';
import 'dart:async';
import 'dart:io' show Platform;

import "package:flutter/material.dart";
import 'package:msrc/login/login.dart';
import 'package:msrc/menu/menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../c.dart';

class Splash extends StatefulWidget {
  const Splash({ Key? key}) : super(key: key);

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState(){
    super.initState();

    _navigatetohome();
  }

  _navigatetohome()async{


    await Future.delayed(const Duration(milliseconds: 3000), (){});

    var pref = await SharedPreferences.getInstance();
    //Get saved access token. If null it means user is not logged in yet
    //so direct user to the login screen otherwise direct the user to the menu

    var token = pref.get(ACCESS_TOKEN);
    if (token == null) {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (_) => Login()));
    }else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Menu()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
        ),
        home: Scaffold(
            body: Center(
                child: _buildSplash()
            )
        )
    );
  }

  Container _buildSplash(){

    // Platform.isAndroid
    // Platform.isFuchsia
    // Platform.isIOS
    // Platform.isLinux
    // Platform.isMacOS
    // Platform.isWindows

    if (Platform.isAndroid | Platform.isIOS) {
      print('MOBILE');

      return Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/splash.jpg'),
                fit: BoxFit.cover)
        ),

      );
    } else {

      print('DESKTOP');

      return Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/splash_windows.jpg'),
                fit: BoxFit.cover)
        ),

      );
    }
  }
}