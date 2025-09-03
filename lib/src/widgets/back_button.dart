import 'package:flutter/material.dart';

Widget backButton(BuildContext ctx, Color color) {
  return IconButton(
    onPressed: () {
      Navigator.pop(ctx);
    },
    icon: Icon(Icons.arrow_back, color: color, size: 32),
  );
}
