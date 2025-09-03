import 'package:entregas/src/colors/colors.dart';
import 'package:entregas/src/widgets/back_button.dart';
import 'package:entregas/src/widgets/input.dart';
import 'package:entregas/src/widgets/rounded_button.dart';
import 'package:entregas/src/widgets/titulo.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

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
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Titulo(
                texto: 'Create an account',
                color: Colors.black,
                size: 30,
                bold: true,
              ),
              Input(hint: 'Username', teclado: TextInputType.text),
              Input(hint: 'Email', teclado: TextInputType.emailAddress),
              Input(hint: 'Phone', teclado: TextInputType.phone),
              Input(hint: 'Date of birth', teclado: TextInputType.datetime),
              Input(
                hint: 'Password',
                teclado: TextInputType.visiblePassword,
                ocultar: true,
              ),
              roundedButton(
                color: orange,
                label: 'Sign up',
                radius: 30,
                func: () {
                  Navigator.pushNamed(context, 'tabs');
                },
                // funcion: navegar,
              ),
              Titulo(
                padding: EdgeInsets.symmetric(vertical: 30),
                texto:
                    'By clicking Sign up you agree to the following terms and Conditions whithout reservations',
                color: Colors.black,
                size: 13,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
