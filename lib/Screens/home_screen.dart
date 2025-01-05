import 'package:calculator_app/constant/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/textfield.dart';
import '../widgets/Buttons.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scrrenHeight = MediaQuery.sizeOf(context).height;
    final padding = EdgeInsets.symmetric(horizontal: 25,vertical: 30);
    final decoration =  BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.0))
    );
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator App'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          CustomTextField(),
          Spacer(),
          Container(
            height: scrrenHeight * 0.7,
            width: double.infinity,
            padding: padding,
            decoration: decoration,
            child: Buttons(),
          )
        ],
      ),
    );
  }
}


