import 'package:entregas/src/ui/colors/colors.dart';
import 'package:flutter/material.dart';

class PriceFilter extends StatefulWidget {
  const PriceFilter({super.key});

  @override
  State<PriceFilter> createState() => _PriceFilterState();
}

class _PriceFilterState extends State<PriceFilter> {
  RangeValues _values = RangeValues(0.3, 1);
  int minPrice = 0, maxPrice = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('\$ $minPrice', style: TextStyle(fontSize: 16)),
        Container(
          width: 300,
          child: RangeSlider(
            onChanged: (valores) {
              _values = valores;
              minPrice = _values.start.round();
              maxPrice = _values.end.round();
              setState(() {});
            },

            activeColor: orange,
            inactiveColor: gris,
            values: _values,
            min: 0,
            max: 200,
          ),
        ),
        Text('\$ $maxPrice', style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
