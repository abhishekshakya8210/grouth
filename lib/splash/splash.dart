import 'dart:async';

import 'package:flutter/material.dart';


class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center( child: Column(children: [
        Text('Splash Screen',style: TextStyle(fontSize: 30,color: Colors.green),),
        CircularProgressIndicator()
      ],),),
    );
  }
}