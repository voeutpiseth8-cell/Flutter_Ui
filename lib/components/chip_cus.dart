import 'package:avatar/const/app_color.dart';
import 'package:avatar/const/app_const.dart';
import 'package:flutter/material.dart';

class ChipCus extends StatelessWidget {
  const ChipCus({super.key, required this.label, this.isShowBage = false});
  final String label;
  final bool isShowBage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: chipColor,
            borderRadius: BorderRadius.circular(raduisBtn),
          ),
          padding: EdgeInsets.symmetric(horizontal: paddingScreen, vertical: 6),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
        ),
        if (isShowBage)
          Positioned(
            right: 0,
            child: Icon(Icons.circle, color: greenColor, size: 12),
          ),
      ],
    );
  }
}
