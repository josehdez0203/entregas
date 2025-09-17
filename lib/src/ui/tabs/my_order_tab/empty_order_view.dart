import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class EmptyOrderView extends StatelessWidget {
  const EmptyOrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      appBar: AppBar(
        elevation: 0.5,
        leading: Text(''),
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Titulo(texto: 'My order', size: 17, bold: true),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                width: 216,
                height: 216,
                image: AssetImage('assets/emptyOrder.png'),
              ),
              Titulo(texto: 'Cart empty', size: 25, bold: true, color: gris),
              Titulo(
                padding: EdgeInsets.only(top: 20),
                texto:
                    'Good food is allways coocking! Go ahead, order some yummy items from the menu',
                size: 17,
                color: gris,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
