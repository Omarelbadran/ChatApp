import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
   CustomButton({
    super.key, required this.text , this.onPressed
  });
   VoidCallback? onPressed;
  String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: Size(double.infinity, 50),
      ),
      child: Text(text), );
  }
}