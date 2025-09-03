import 'package:flutter/material.dart';

class Titulo extends StatelessWidget {
  const Titulo({
    super.key,
    required this.texto,
    this.color = Colors.black,
    required this.size,
    this.bold = false,
    this.padding = EdgeInsets.zero,
    this.textAlign = TextAlign.justify,
  });
  final String texto;
  final Color color;
  final double size;
  final bool bold;
  final EdgeInsetsGeometry padding;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Text(
        texto,
        textAlign: textAlign,
        style: TextStyle(
          color: color,
          fontWeight: bold ? FontWeight.bold : FontWeight.w400,
          fontSize: size,
        ),
      ),
    );
  }
}
