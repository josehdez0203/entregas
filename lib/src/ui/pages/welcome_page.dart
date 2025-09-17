import 'dart:ui';

import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/rounded_button.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1754765297352-c63d9713895d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHwyNnx8fGVufDB8fHx8fA%3D%3D',
                ),
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 1.0),
              child: Container(
                color: Colors.black.withValues(alpha: 0.3),
              ), // withOpacity(0.3)),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Titulo(
                texto: "Delivered Fast Food to your door",
                color: Colors.white,
                size: 50,
                bold: true,
              ),
              Titulo(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 30,
                ),
                texto:
                    "Set exact location to find the right restaurants near you",
                color: Colors.white,
                size: 17,
              ),
              roundedButton(
                label: 'Login',
                radius: 20,
                color: orange,
                func: () {
                  // print("#️⃣  Hola");
                  Navigator.pushNamed(context, 'login');
                },
              ),

              SizedBox(height: 10),
              roundedButton(
                label: 'Connect with facebook',
                radius: 20,
                icon: AssetImage('assets/facebook.png'),
                func: () {
                  Navigator.pushNamed(context, 'login');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
