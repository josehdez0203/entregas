import 'package:entregas/src/ui/colors/colors.dart';
import 'package:flutter/material.dart';

class Input extends StatelessWidget {
  const Input({
    super.key,
    required this.hint,
    required this.teclado,
    this.ocultar = false,
  });
  final String hint;
  final TextInputType teclado;
  final bool ocultar;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20),
      padding: EdgeInsets.only(left: 20),
      decoration: BoxDecoration(
        color: gris,
        borderRadius: BorderRadius.circular(40),
      ),
      child: TextField(
        obscureText: ocultar,
        keyboardType: teclado,
        decoration: InputDecoration(
          hintText: hint,
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    );
  }
}
