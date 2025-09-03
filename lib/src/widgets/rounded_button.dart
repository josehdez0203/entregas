import 'package:flutter/material.dart';

import '../colors/colors.dart';

Widget roundedButton({
  // required BuildContext context,
  required String label,
  required double radius,
  required Function func,
  Color? color,
  ImageProvider? icon,
}) {
  color ??= fbButtonColor;
  return Container(
    margin: EdgeInsets.only(top: 20),
    height: 45,
    width: 350,
    child: ElevatedButton(
      onPressed: () {
        func();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(radius),
        ),
      ),
      child: icon == null
          ? Text(
              label,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(image: icon, width: 20, height: 20),
                Container(
                  margin: EdgeInsets.only(left: 10),
                  child: Text(
                    label,
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ),
              ],
            ),
    ),
  );
}
