import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/message_model.dart';
class ChatBuble extends StatelessWidget {
   ChatBuble({
    super.key,
     required this.message
  });
   final MessageModel message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(left: 16 , top: 32, bottom: 32, right: 32),
        margin: EdgeInsets.all(16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
              bottomRight: Radius.circular(32),
            ),
            color: kPrimaryColor
        ),
        child: Text(message.message, style: TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),),
      ),
    );
  }
}