import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/cuisine_widget.dart';
import 'package:entregas/src/ui/widgets/list_tile_check.dart';
import 'package:entregas/src/ui/widgets/price_filter.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  bool topRated = false;
  bool nearMe = false;
  bool highToLow = false;
  bool lowToHigh = false;
  bool popular = false;

  // List<String> cocinas = [
  //   "American",
  //   "Asian",
  //   "Suchi",
  //   "Pizza",
  //   'Fast food',
  //   'Vietnamese',
  // ];
  //
  // List<bool> datos = List<bool>.generate(6, (index) => false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(context),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Titulo(
                texto: "CUSINES",
                color: gris,
                size: 20,
                padding: EdgeInsets.all(5),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: CuisineWidget(),
              ),
              Titulo(
                texto: "SORT BY",
                color: Colors.black38,
                size: 20,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              Column(
                children: [
                  ListTileCheck(
                    texto: "Top Rates",
                    active: topRated,
                    func: () {
                      setState(() {});
                      topRated = !topRated;
                    },
                  ),
                  ListTileCheck(
                    texto: "Nearest Me",
                    active: nearMe,
                    func: () {
                      setState(() {});
                      nearMe = !nearMe;
                    },
                  ),
                  ListTileCheck(
                    texto: "Cost High to Low",
                    active: highToLow,
                    func: () {
                      setState(() {});
                      highToLow = !highToLow;
                    },
                  ),
                  ListTileCheck(
                    texto: "Cost Low to High",
                    active: lowToHigh,
                    func: () {
                      setState(() {});
                      lowToHigh = !lowToHigh;
                    },
                  ),
                  ListTileCheck(
                    texto: "Most Popular",
                    active: popular,
                    func: () {
                      setState(() {});
                      popular = !popular;
                    },
                  ),
                ],
              ),
              Titulo(
                texto: "FILTER",
                color: Colors.black38,
                size: 20,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              Column(
                children: [
                  ListTileCheck(
                    texto: "Open Now",
                    active: topRated,
                    func: () {
                      setState(() {});
                      topRated = !topRated;
                    },
                  ),
                  ListTileCheck(
                    texto: "Credit Cards",
                    active: topRated,
                    func: () {
                      setState(() {});
                      topRated = !topRated;
                    },
                  ),
                  ListTileCheck(
                    texto: "Alcohol Served",
                    active: topRated,
                    func: () {
                      setState(() {});
                      topRated = !topRated;
                    },
                  ),
                ],
              ),
              Titulo(
                texto: "PRICE",
                color: Colors.black38,
                size: 20,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              PriceFilter(),
            ]),
          ),
        ],
      ),
    );
  }
}

AppBar _appBar(BuildContext context) {
  return AppBar(
    elevation: 0.5,
    backgroundColor: Colors.white,
    title: Titulo(
      texto: "Filters",
      color: Colors.black,
      size: 17,
      padding: EdgeInsets.all(5),
      bold: true,
    ),
    centerTitle: true,
    leading: Container(
      padding: EdgeInsets.only(top: 20, left: 7),
      child: Titulo(
        padding: EdgeInsets.zero,
        texto: 'Reset',
        color: Colors.black,
        size: 17,
      ),
    ),
    actions: [
      GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          padding: EdgeInsets.only(top: 20, right: 10),
          child: Titulo(
            padding: EdgeInsets.zero,
            texto: 'Done',
            color: orange,
            size: 17,
          ),
        ),
      ),
    ],
  );
}
