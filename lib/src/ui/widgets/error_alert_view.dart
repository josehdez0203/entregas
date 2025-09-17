import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/rounded_button.dart';
import 'package:flutter/material.dart';

class ErrorAlertView {
  static Future showErrorAlertDialog({
    required BuildContext context,
    required String subtitle,
    dynamic Function()? ctaButtonAction,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SizedBox(
            height: 320,
            child: Column(
              children: [
                const Image(
                  image: AssetImage('assets/helpicon.png'),
                  width: 130,
                  height: 130,
                ),
                Container(
                  margin: EdgeInsets.all(15),
                  child: Text(
                    'Network error',
                    style: TextStyle(color: gris, fontSize: 20),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 15),
                  child: Text(
                    subtitle,
                    style: TextStyle(
                      color: gris,
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                    ),
                  ),
                ),
                roundedButton(
                  label: 'Ir al inicio',
                  radius: 20,
                  color: orange,
                  func: () {
                    Navigator.pushNamed(context, 'home');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
