import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

Widget headerText({
  required String header,
  required String action,
  Color color = Colors.black,
  Function? func,
}) {
  return Container(
    padding: EdgeInsets.only(left: 10),
    child: Row(
      children: [
        Titulo(
          texto: header,
          color: color,
          size: 20,
          bold: true,
          padding: EdgeInsets.only(left: 10),
        ),
        Spacer(),
        GestureDetector(
          onTap: () {
            func!();
          },
          child: Row(
            children: [
              Titulo(
                texto: action,
                color: orange,
                size: 15,
                padding: EdgeInsets.only(right: 5),
              ),
              Icon(Icons.play_arrow),
            ],
          ),
        ),
      ],
    ),
  );
}
