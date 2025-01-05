import 'package:calculator_app/Screens/home_screen.dart';
import 'package:calculator_app/constant/colors.dart';
import 'package:calculator_app/widgets/textfield.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: MyHomepage(),
      title: 'Calculator',
      theme: ThemeData.dark(),
    );
  }
}

class MyHomepage extends StatelessWidget{
  const MyHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

