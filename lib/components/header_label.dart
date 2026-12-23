import 'package:avatar/const/app_color.dart';
import 'package:avatar/const/app_const.dart';
import 'package:flutter/material.dart';

class HeaderLabel extends StatelessWidget {
  const HeaderLabel({super.key, required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: paddingScreen - 4,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 22,
            color: primaryColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        child,
      ],
    );
  }
}
