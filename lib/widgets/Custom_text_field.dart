// ignore_for_file: prefer_const_constructors, file_names

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget{
   CustomTextField({Key? key, this.hintText,this.labelText, this.onChanged}) : super(key: key) ;
  String ?hintText;
  String ?labelText;
  Function (String) ?onChanged;


  @override
  Widget build(BuildContext context) {

    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 7.0),
      child: TextFormField(
        validator: (value) {
          if(value!.isEmpty ){
            return  "plese enter your email and password";

          }
        },

        onChanged: onChanged ,
        style: TextStyle(
          color: Colors.white,
        ),
      
                        
                        decoration: InputDecoration(
                         
                          
      
      
                          hintText: hintText,
                          hintStyle: TextStyle(
                            color: Colors.white,
                          ),
                          labelText: labelText,
                          labelStyle: TextStyle(
                            color: Colors.white
                          ),
                          contentPadding: EdgeInsets.all(3),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white),
                              ),
                        border: OutlineInputBorder(),
                        ),
                      ),
    );
  }
}