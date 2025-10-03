import 'package:flutter/material.dart';
import '../atoms/custom_icon.dart';
import '../atoms/custom_text.dart';

class InfoCard extends StatelessWidget {
  final IconData iconData;
  final String text;
  final Color backgroundColor;
  final Color contentColor;

  const InfoCard({
    super.key,
    required this.iconData,
    required this.text,
    this.backgroundColor = Colors.blueAccent,
    this.contentColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIcon(
            icon: iconData,
            color: contentColor,
          ),
          const SizedBox(width: 12.0),
          CustomText(
            text: text,
            color: contentColor,
            fontSize: 18.0,
          ),
        ],
      ),
    );
  }
}