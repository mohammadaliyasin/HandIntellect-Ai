import "package:flutter/material.dart";





class CustomIconButton extends StatelessWidget {
  final IconData iconData;
  final double size;
  final Color color;
  const CustomIconButton({super.key, required this.iconData, required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(
      iconData,
      size: size,
      color: color,
    );
  }
}