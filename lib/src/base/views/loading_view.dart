import 'package:entregas/src/ui/colors/colors.dart';
import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            CircularProgressIndicator(backgroundColor: orange),
            SizedBox(height: 10),
            Text('loading..'),
          ],
        ),
      ),
    );
  }
}
