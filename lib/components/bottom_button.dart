import 'package:bmi_calculator/components/constant.dart';
import 'package:flutter/material.dart';

class BottomButton extends StatelessWidget {
  final Function()? onTap;
  final String? title;
  BottomButton({required this.onTap, this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80.0,
        width: double.infinity,
        color: primaryColor,
        child: Container(
          alignment: Alignment.center,
          child: Text(
            title ?? '',
            style: TextStyle(
                color: Colors.black,
                fontSize: 24.0,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
