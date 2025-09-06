import 'package:flutter/material.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/models/message_model.dart';

class Chatbuble extends StatelessWidget {
  final MessageModel message;
  const Chatbuble({
    Key? key, required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
       
        margin: EdgeInsets.all(16),
     
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16)
          ),
          color: kPraimiryColor,
        ),
       
        child: Text(message.text,
        style: TextStyle(
          color: Colors.white
        ),
        ),
      ),
    );
  }
}
class Chatbubleforfrind extends StatelessWidget {
  final MessageModel message;
  const Chatbubleforfrind({
    Key? key, required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
       
        margin: EdgeInsets.all(16),
     
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16)
          ),
          color: Color(0xff006d84),
        ),
       
        child: Text(message.text,
        style: TextStyle(
          color: Colors.white
        ),
        ),
      ),
    );
  }
}