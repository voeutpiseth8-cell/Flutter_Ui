import 'package:avatar/const/app_color.dart';
import 'package:flutter/material.dart';

class BtnCus extends StatelessWidget {
  BtnCus({
    super.key,
    required this.icon,
    this.isShowbadge = true,
    this.btnbgColor,
    this.iconColor,
  });
  final bool isShowbadge;
  final IconData icon;
  final Color? btnbgColor;
  final Color? iconColor;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(icon, color: iconColor ?? mainColor),
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(btnbgColor ?? btnColor),
          ),
        ),
        if (isShowbadge)
          Positioned(
            right: 4,
            child: Icon(Icons.circle, color: mainColor, size: 12),
          ),
      ],
    );
  }
}
