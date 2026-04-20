import 'package:flutter/material.dart';

class HeaderTitleWidget extends StatelessWidget {
  const HeaderTitleWidget({
    required this.title,
    super.key,
    required this.color,
    this.fontSize = 20,
  });
  final String title;
  final Color color;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.w500,
          color: color,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
