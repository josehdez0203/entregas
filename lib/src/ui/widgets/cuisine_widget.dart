import 'package:entregas/src/ui/colors/colors.dart';
import 'package:flutter/material.dart';

class CuisineWidget extends StatefulWidget {
  const CuisineWidget({super.key});

  @override
  State<CuisineWidget> createState() => _CuisineWidgetState();
}

class _CuisineWidgetState extends State<CuisineWidget> {
  List<String> cocinas = ["American", "Asian"];
  String selected = "";
  bool selAmerican = false;
  bool selAsian = false;
  bool selSushi = false;
  bool selPizza = false;
  bool selDesert = false;
  bool selFastfood = false;
  bool selVietnamese = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _roundButtonFilter(
              func: () {
                setState(() {});
                selAmerican = !selAmerican;
                print("HOLA $selAmerican");
              },
              texto: 'American',
              active: selAmerican,
            ),
            _roundButtonFilter(
              func: () {
                setState(() {
                  selAsian = !selAsian;
                });
              },
              texto: 'Asian',
              active: selAsian,
            ),
            _roundButtonFilter(
              func: () {
                setState(() {
                  selSushi = !selSushi;
                });
              },
              texto: 'Sushi',
              active: selSushi,
            ),
            _roundButtonFilter(
              func: () {
                setState(() {
                  selSushi = !selSushi;
                });
              },
              texto: 'Sushi',
              active: selSushi,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _roundButtonFilter(
              func: () {
                setState(() {});
                selPizza = !selPizza;
                print("HOLA $selPizza");
              },
              texto: 'Pizza',
              active: selPizza,
            ),
            _roundButtonFilter(
              func: () {
                setState(() {
                  selFastfood = !selFastfood;
                });
              },
              texto: 'Fast food',
              active: selFastfood,
            ),
            _roundButtonFilter(
              func: () {
                setState(() {
                  selVietnamese = !selVietnamese;
                });
              },
              texto: 'Vietnamese',
              active: selVietnamese,
            ),
          ],
        ),
      ],
    );
  }
}

Widget _roundButtonFilter({
  required Function func,
  required String texto,
  required bool active,
  double radio = 20,
}) {
  return ElevatedButton(
    onPressed: () {
      func();
    },
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radio)),
    ),
    child: Text(texto, style: TextStyle(color: active ? orange : Colors.black)),
  );
}
