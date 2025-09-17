import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/alert_dialog.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/rounded_button.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Builder(
          builder: (context) {
            return backButton(context, Colors.black);
          },
        ),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Titulo(
                texto: 'Forgot Password',
                color: Colors.black,
                size: 30,
                bold: true,
              ),
              Titulo(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                texto:
                    'Please enter your email address. You will receive a link',
                color: Colors.black,
                size: 15,
              ),
              _emailInput(),
              roundedButton(
                color: orange,
                radius: 30,
                label: 'Send',
                func: () {
                  _showAlert(context);
                },
                // funcion: () => _showAlert(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emailInput() {
    return Container(
      margin: EdgeInsets.only(top: 40),
      padding: const EdgeInsets.only(left: 20),
      decoration: BoxDecoration(
        color: Color.fromRGBO(142, 142, 147, 1.2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: 'Email',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    );
  }

  void _showAlert(BuildContext context) {
    alerta(
      context,
      AssetImage("assets/lock.png"),
      "Your Password has been reset",
      "Your shortly receive an email with the code to setup a new password",
      "Done",
      roundedButton(
        label: "Done",
        color: orange,
        func: () {
          Navigator.pushNamed(context, 'login');
        },
        radius: 20,
      ),
    );
  }
}
