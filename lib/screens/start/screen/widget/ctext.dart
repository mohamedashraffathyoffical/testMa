import 'package:flutter/material.dart';

class Ctext extends StatelessWidget {
  const Ctext({
    super.key,
    required this.color,
    required this.fontSize,
    required this.fontWeight, required this.textS,
  });
  final String textS;
  final Color color;
  final double fontSize;
  final FontWeight? fontWeight;
  @override
  Widget build(BuildContext context) {
    return Text(
      textS,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      ),
      textAlign: TextAlign.center,
    );
  }
}
