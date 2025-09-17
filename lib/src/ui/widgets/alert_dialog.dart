import 'package:flutter/material.dart';

void alerta(
  BuildContext ctx,
  ImageProvider<Object> image,
  String title,
  String subtitle,
  String label,
  Widget actionButton,
) {
  showDialog(
    barrierDismissible: true,
    context: ctx,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        content: Container(
          height: 400,
          child: Column(
            children: [
              Image(image: image, width: 130, height: 130),
              Container(
                margin: EdgeInsets.all(15),
                child: Text(
                  title,
                  style: TextStyle(
                    // color: gris,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(15),
                child: Text(
                  subtitle,
                  style: TextStyle(
                    // color: fbButtonColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              actionButton,
            ],
          ),
        ),
      );
    },
  );
}
