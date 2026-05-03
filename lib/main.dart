
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider2/controller/colorcontroller.dart';
import 'package:provider2/view/homescreen.dart';

void main(){
  runApp(ChangeNotifierProvider(create: (_)=> ColorController(),
  child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
    );
  }
}