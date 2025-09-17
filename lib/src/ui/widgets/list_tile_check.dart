import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class ListTileCheck extends StatefulWidget {
  final String texto;
  bool active;
  final Function func;
  ListTileCheck({
    super.key,
    required this.texto,
    required this.active,
    required this.func,
  });
  @override
  State<ListTileCheck> createState() => _ListTileCheckState();
}

class _ListTileCheckState extends State<ListTileCheck> {
  @override
  Widget build(BuildContext context) {
    return listTile(
      texto: widget.texto,
      func: widget.func,
      active: widget.active,
    );
  }
}

Widget listTile({
  required String texto,
  required Function func,
  required bool active,
}) {
  return Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      onTap: () {
        func();
      },
      title: Titulo(
        texto: texto,
        color: active ? orange : Colors.black38,
        size: 17,
      ),
      trailing: Icon(Icons.check, color: active ? orange : Colors.black38),
    ),
  );
}
