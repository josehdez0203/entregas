import 'package:entregas/src/colors/colors.dart';
import 'package:entregas/src/tabs/my_order_tab/empty_order_view.dart';
import 'package:entregas/src/widgets/headers_text.dart';
import 'package:entregas/src/widgets/titulo.dart';
import 'package:flutter/material.dart';

class MyOrderTab extends StatefulWidget {
  const MyOrderTab({super.key});

  @override
  State<MyOrderTab> createState() => _MyOrderTabState();
}

class _MyOrderTabState extends State<MyOrderTab> {
  final emptyOrderState = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: emptyOrderState
          ? EmptyOrderView()
          : CustomScrollView(
              slivers: [
                SliverAppBar(
                  elevation: 0.5,
                  leading: Text(''),
                  backgroundColor: Colors.white,
                  centerTitle: true,
                  title: Titulo(texto: 'My order', size: 17, bold: true),
                ),
                SliverList(
                  delegate: SliverChildListDelegate([
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [_orders(context), _checkoutResume(context)],
                      ),
                    ),
                  ]),
                ),
              ],
            ),
    );
  }
}

Widget _orders(BuildContext context) {
  return Column(
    children: [_cardOrder(context), _cardOrder(context), _cardOrder(context)],
  );
}

Widget _cardOrder(BuildContext context) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 10),
    margin: EdgeInsets.symmetric(vertical: 10),
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Color.fromRGBO(248, 248, 248, 1),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(210, 211, 215, 1),
          spreadRadius: 1,
          blurRadius: 4,
        ),
      ],
    ),
    child: Column(
      children: [
        Row(children: [_cardOrderTopContent()]),
        Column(
          children: [
            _items(context),
            _items(context),
            _items(context),
            _items(context),
          ],
        ),
        _moreItemsSugestion(context),
      ],
    ),
  );
}

Widget _cardOrderTopContent() {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(top: 7, right: 20),
          child: Titulo(
            texto: 'Little Creatures - Club Street',
            size: 20,
            bold: true,
          ),
        ),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.location_on, color: gris, size: 16),
              Titulo(texto: '87 Botsford Circle Apt', size: 13, color: gris),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                width: 112,
                height: 20,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    shape: StadiumBorder(),
                  ),
                  child: Titulo(
                    texto: 'Free delivery',
                    size: 11,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _items(BuildContext context) {
  return Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Titulo(texto: 'Special Gajananad Bhel', size: 15, color: orange),
          Titulo(
            texto: 'Mixed vegetables, Chicken Egg',
            size: 12,
            color: Colors.black54,
          ),
        ],
      ),
      trailing: Titulo(texto: '\$ 17.20', size: 15, color: Colors.black54),
    ),
  );
}

Widget _moreItemsSugestion(BuildContext context) {
  return Container(
    child: ListTile(
      title: Titulo(texto: 'Add more items', size: 17, color: Colors.red),
    ),
  );
}

Widget _checkoutResume(BuildContext context) {
  return Container(
    padding: EdgeInsets.all(10),
    margin: EdgeInsets.symmetric(vertical: 10),
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(210, 211, 215, 1),
          spreadRadius: 1,
          blurRadius: 4,
        ),
      ],
    ),
    child: Column(
      children: [
        _itemCheckout(title: 'Subtotal', value: '\$ 93.40', context: context),
        _itemCheckout(title: 'Tax & Fees', value: '\$ 2.00', context: context),
        _itemCheckout(title: 'Delivery', value: 'Free', context: context),
        buttonCheckout(context),
      ],
    ),
  );
}

Widget _itemCheckout({
  required String title,
  required String value,
  required BuildContext context,
}) {
  return Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: ListTile(
      title: Titulo(texto: title, size: 15),
      trailing: Titulo(texto: value, size: 15),
    ),
  );
}

Widget buttonCheckout(BuildContext context) {
  return Container(
    width: double.infinity,
    height: 45,
    margin: EdgeInsets.only(top: 10),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: orange,
        elevation: 0.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(),
          Container(
            margin: EdgeInsets.only(left: 50),
            child: Titulo(
              texto: 'Continue',
              size: 17,
              color: Colors.white,
              bold: true,
            ),
          ),
          Container(
            child: Titulo(
              texto: '\$ 95.40',
              size: 15,
              color: Colors.white,
              bold: true,
            ),
          ),
        ],
      ),
    ),
  );
}
