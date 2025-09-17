import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

import '../colors/colors.dart';

Widget cardVertical({
  required BuildContext context,
  required double width,
  required double height,
  required ImageProvider<Object> image,
  required String title,
  required String subtitle,
}) {
  return Container(
    width: MediaQuery.of(context).size.width / 2.5,
    margin: EdgeInsets.all(5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image(
            width: width,
            height: height,
            fit: BoxFit.cover,
            image: image,
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Titulo(
              texto: title,
              size: 15,
              color: Colors.black,
              bold: true,
              padding: EdgeInsets.symmetric(horizontal: 5),
            ),
            Container(
              margin: EdgeInsets.only(top: 2),
              child: Titulo(
                texto: subtitle,
                color: gris,
                padding: EdgeInsets.symmetric(horizontal: 5),
                size: 13,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
