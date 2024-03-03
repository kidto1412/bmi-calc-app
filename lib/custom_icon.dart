import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  CustomIcon({required this.icon, this.gender, this.iconSize});
  final IconData icon;
  final String? gender;
  final double? iconSize;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: iconSize,
        ),
        SizedBox(
          height: 10.0,
        ),
        Text(gender ?? '')
      ],
    );
  }
}
