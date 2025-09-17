import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';
import '../colors/colors.dart';

Widget cardFavorites({
  required BuildContext context,
  required ImageProvider<Object> image,
  required String title,
  required String subtitle,
  required String review,
  required String ratings,
  String? buttonText,
  EdgeInsetsGeometry margin = const EdgeInsets.all(5),
  EdgeInsetsGeometry padding = const EdgeInsets.all(5),
  bool isFavourite = false,
}) {
  return Container(
    width: double.infinity,
    margin: margin,
    padding: padding,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(210, 211, 215, 1),
          offset: Offset(0, 5),
          blurRadius: 10,
        ),
      ],
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image(width: 80, height: 80, fit: BoxFit.cover, image: image),
        ),
        Container(
          // decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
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
                          width: 86,
                          height: 18,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: amarillo,
                              padding: EdgeInsets.symmetric(horizontal: 5),
                            ),
                            onPressed: () {},
                            child: Text(
                              buttonText,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                ],
              ),
            ],
          ),
        ),
        Spacer(),
        Container(
          alignment: Alignment.topRight,
          child: IconButton(
            onPressed: () {},
            icon: isFavourite
                ? Icon(Icons.bookmark)
                : Icon(Icons.bookmark_outlined),
            color: isFavourite ? Colors.red : gris,
          ),
        ),
      ],
    ),
  );
}
