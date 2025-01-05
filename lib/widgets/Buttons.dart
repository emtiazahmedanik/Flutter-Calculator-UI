import 'package:calculator_app/constant/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Buttons extends StatelessWidget {
  const Buttons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var textstyle = TextStyle(fontSize: 32,fontWeight: FontWeight.w600);
    var textstyle2 = TextStyle(fontSize: 32,fontWeight: FontWeight.w600,color: Colors.green);
    return Padding(
      padding: EdgeInsets.all(2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButtons( textstyle2,"C"),
                CustomButtons(textstyle2, "/"),
                CustomButtons( textstyle2,"X"),
                CustomButtons(textstyle2, "AC")
              ],
            ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButtons( textstyle,"7"),
              CustomButtons(textstyle, "8"),
              CustomButtons( textstyle,"9"),
              CustomButtons(textstyle2, "-")
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButtons( textstyle,"4"),
              CustomButtons(textstyle, "5"),
              CustomButtons( textstyle,"6"),
              CustomButtons(textstyle2, "+")
            ],
          ),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomButtons( textstyle,"1"),
                          CustomButtons(textstyle, "2"),
                          CustomButtons( textstyle,"3"),

                        ],
                      ),
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomButtons( textstyle,"0"),
                          CustomButtons(textstyle, "."),
                          CustomButtons( textstyle,"%"),

                        ],
                      ),
                    ],
                  ),
              ),
              SizedBox(width: 10,),

              Column(
                children: [
                  Container(
                    height: 160,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(36),
                    ),
                    child: Center(
                      child: Text("=",style: TextStyle(fontSize: 32,fontWeight: FontWeight.w600),),
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}

class CustomButtons extends StatelessWidget {

  final TextStyle textstyle;
  final String text;
  CustomButtons(this.textstyle, this.text, {super.key});
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 36,
      backgroundColor: AppColors.secondary2Color,
      child: Text(
          text,
          style: textstyle,
      ),

    );
  }


}