import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color color;
  final double width;
  final double height;
  final TextStyle textStyle;

  const MyButton({
    Key? key,
    required this.onPressed,
    required this.text,
    this.color = Colors.blue,
    this.width = 200.0,
    this.height = 50.0,
    this.textStyle = const TextStyle(color: Colors.white, fontSize: 16.0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        child: Text(
          text,
          style: textStyle,
        ),
      ),
    );
  }
}
