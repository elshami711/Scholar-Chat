// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, file_names

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomButom extends StatelessWidget{
CustomButom({ required this.butomname,this.onTap});
String butomname;
VoidCallback ? onTap;

  @override
  Widget build(BuildContext context) {
    

   return GestureDetector(
    onTap:  onTap,
      
    
     child: Container(
              
                height: 50,
                width: double.infinity,
                alignment: Alignment.center,
                margin: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                ),
                child: Text(butomname,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                ),
                ),
               ),
   );
            
  }
}