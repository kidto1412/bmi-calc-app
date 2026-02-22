import 'package:bmi_calculator/components/constant.dart';
import 'package:flutter/material.dart';

class CustomRoundedButton extends StatelessWidget {
  CustomRoundedButton({this.icon, this.width, this.height, this.onPressed});
  final IconData? icon;
  final double? width;
  final double? height;
  final Function? onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      child: Icon(
        icon,
        color: Colors.black,
      ),
      onPressed: () {
        onPressed != null ? onPressed!() : ();
      },
      constraints: BoxConstraints.tightFor(width: width, height: height),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
      fillColor: primaryColor,
    );
  }
}
