import 'dart:async';

import 'package:flutter/material.dart';
import 'package:warsi_admin/loginpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      home: SplashScreen()
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState(){
    super.initState();
    Timer(Duration(seconds: 4),()=>Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>LoginScreen())));
  }


  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Image.asset('assets/waingo.png'),
          SizedBox(
            height: 40,
          ),
          Text('Wasing Goo Admin Pannel',style: TextStyle(fontSize: 24,fontStyle: FontStyle.italic),)
        ],
      )
    );
  }
}


