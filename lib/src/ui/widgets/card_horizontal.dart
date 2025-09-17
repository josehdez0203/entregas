import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

import '../colors/colors.dart';

Widget cardHorizontal({
  required BuildContext context,
  // required double width,
  // required double height,
  required ImageProvider<Object> image,
  required String title,
  required String subtitle,
  required String review,
  required String ratings,
  String? buttonText,
  EdgeInsetsGeometry margin = const EdgeInsets.all(5),
  EdgeInsetsGeometry padding = const EdgeInsets.all(5),
}) {
  return Container(
    width: double.infinity,
    margin: margin,
    padding: padding,
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image(width: 80, height: 80, fit: BoxFit.cover, image: image),
        ),
        Container(
          margin: EdgeInsets.only(left: 10),
          child: Column(
            mainAxisSize: MainAxisSize.max,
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
              Row(
                children: [
                  Icon(Icons.star, color: amarillo, size: 16),
                  Text(
                    "$review, ",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    '  $ratings ratings',
                    style: TextStyle(
                      color: gris,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                  buttonText == null
                      ? Text("")
                      : Container(
                          margin: EdgeInsets.only(left: 10),
                          width: 70,
                          height: 18,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: amarillo,
                              padding: EdgeInsets.symmetric(horizontal: 5),
                            ),
                            onPressed: () {},
                            child: Text(
                              buttonText,
                              style: TextStyle(fontSize: 11),
                            ),
                          ),
                        ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
