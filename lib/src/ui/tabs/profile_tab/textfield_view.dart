import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/utils/screen_size.dart';
import 'package:flutter/material.dart';

class TextfieldView extends StatelessWidget {
  const TextfieldView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _createTextFieldUsername(context),
        _createTextFieldEmail(context),
        _createTextFieldPhone(context),
        _createTextFieldDate(context),
        _createTextFieldAddress(context),
      ],
    );
  }
}

Widget _createTextFieldUsername(BuildContext context) {
  return Container(
    width: screenSize(context).width * 0.85,
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: TextField(
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          hintText: 'Username',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    ),
  );
}

Widget _createTextFieldEmail(BuildContext context) {
  return Container(
    width: screenSize(context).width * 0.85,
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: TextField(
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: 'Email',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    ),
  );
}

Widget _createTextFieldPhone(BuildContext context) {
  return Container(
    width: screenSize(context).width * 0.85,
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: TextField(
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          hintText: 'Phone',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    ),
  );
}

Widget _createTextFieldDate(BuildContext context) {
  return Container(
    width: screenSize(context).width * 0.85,
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: TextField(
        keyboardType: TextInputType.datetime,
        decoration: InputDecoration(
          hintText: 'Date of birth',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    ),
  );
}

Widget _createTextFieldAddress(BuildContext context) {
  return Container(
    width: screenSize(context).width * 0.85,
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: TextField(
        keyboardType: TextInputType.text,
        maxLines: 2,
        decoration: InputDecoration(
          hintText: 'Delivery Address',
          border: OutlineInputBorder(borderSide: BorderSide.none),
        ),
      ),
    ),
  );
}
