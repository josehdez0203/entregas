import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class PlaceDetailPage extends StatelessWidget {
  const PlaceDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: orange,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        label: Titulo(
          texto: 'Añadir a la cesta \$95.40',
          color: Colors.white,
          size: 17,
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 395,
            backgroundColor: orange,
            leading: Builder(
              builder: (context) {
                return backButton(context, Colors.white);
              },
            ),
            actions: [
              Container(
                margin: EdgeInsets.all(10),
                child: Image(
                  width: 28,
                  height: 28,
                  image: AssetImage('assets/share.png'),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.bookmark_border,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Image(
                    width: double.infinity,
                    height: 350,
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjJ8fGZvb2R8ZW58MHx8MHx8fDA%3D',
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(0, 0, 0, 0.4),
                    ),
                    width: double.infinity,
                    height: 350,
                  ),
                  Wrap(
                    children: [
                      _promoButton(),
                      _infoPlace(),
                      _infoPlaceStats(),
                      _offertBanner(),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Titulo(
                texto: 'Featured Items',
                color: Colors.black,
                size: 20,
                bold: true,
                padding: EdgeInsets.only(top: 20, left: 20),
              ),
              sliderCards(),
              Titulo(
                texto: 'Full Menu',
                color: Colors.black,
                size: 20,
                padding: EdgeInsets.only(left: 20, top: 10),
                bold: true,
              ),
              _menuList(context),
              Titulo(
                texto: 'Reviews',
                color: Colors.black,
                size: 20,
                padding: EdgeInsets.only(left: 20, top: 10),
                bold: true,
              ),
              _reviews(context),
              Titulo(
                texto: 'Your Ratings',
                size: 20,
                padding: EdgeInsets.only(left: 20, top: 10),
                bold: true,
              ),
              _yourRatings(context),
              SizedBox(height: 150),
            ]),
          ),
        ],
      ),
    );
  }

  Container _promoButton() {
    return Container(
      margin: EdgeInsets.only(top: 111, left: 30),
      width: 241,
      height: 25,
      child: Row(
        children: [
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: orange),
            child: Titulo(
              padding: EdgeInsets.zero,
              texto: 'Free delivery',
              color: Colors.white,
              size: 12,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _infoPlace() {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 30),
        margin: EdgeInsets.symmetric(vertical: 7),
        child: Titulo(
          padding: EdgeInsets.zero,
          textAlign: TextAlign.left,
          texto: 'Boon Lay Huat Fried Prawn Noodle',
          color: Colors.white,
          size: 30,
          bold: true,
        ),
      ),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Row(
          children: [
            Icon(Icons.location_on, color: gris),
            Titulo(texto: '20 Jameson Manors Apt. 144', color: gris, size: 15),
          ],
        ),
      ),
    ],
  );
}

Widget _infoPlaceStats() {
  return Container(
    height: 70,
    margin: EdgeInsets.only(top: 20),
    padding: EdgeInsets.symmetric(horizontal: 40),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: Colors.white)),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.star, color: Colors.white, size: 19),
                Titulo(texto: '4.5', color: Colors.white, size: 15),
              ],
            ),
            Titulo(texto: '351 Ratings', color: gris, size: 15),
          ],
        ),
        Container(
          height: 40,
          decoration: BoxDecoration(
            border: Border(right: BorderSide(color: Colors.white)),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.bookmark, color: Colors.white, size: 19),
                Titulo(texto: '137k', color: Colors.white, size: 15),
              ],
            ),
            Titulo(texto: 'Favourites', color: gris, size: 15),
          ],
        ),
        Container(
          height: 40,
          decoration: BoxDecoration(
            border: Border(right: BorderSide(color: Colors.white)),
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.photo, color: Colors.white, size: 19),
                Titulo(texto: '137k', color: Colors.white, size: 15),
              ],
            ),
            Titulo(texto: 'Photos', color: gris, size: 15),
          ],
        ),
      ],
    ),
  );
}

Widget _offertBanner() {
  return Container(
    color: Color.fromRGBO(255, 237, 214, 1),
    padding: EdgeInsets.all(20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Titulo(
              texto: 'New! Try Pickup',
              color: orange,
              size: 15,
              bold: true,
            ),
            Titulo(
              texto:
                  'Pickup on your time. Your order is \n ready when you are.',
              color: Colors.black54,
              size: 13,
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Titulo(
            texto: 'Order now',
            color: Colors.white,
            size: 13,
            bold: true,
          ),
        ),
      ],
    ),
  );
}

Widget sliderCards() {
  return Container(
    height: 230,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemBuilder: (_, index) {
        return _card();
      },
    ),
  );
}

Widget _card() {
  return Container(
    margin: EdgeInsets.all(8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image(
            height: 100,
            width: 200,
            fit: BoxFit.cover,
            image: NetworkImage(
              'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTZ8fGZvb2R8ZW58MHx8MHx8fDA%3D',
            ),
          ),
        ),
        Titulo(
          texto: 'Peanut Chaat width Dahi',
          color: Colors.black,
          size: 15,
          bold: true,
          padding: EdgeInsets.only(top: 10, left: 10),
        ),
        Titulo(
          texto: '\$ 9.50',
          color: gris,
          size: 14,
          padding: EdgeInsets.only(top: 5, left: 10),
        ),
        Row(
          children: [
            Container(
              margin: EdgeInsets.only(top: 5),
              child: Titulo(
                texto: 'Selecciona',
                color: orange,
                size: 15,
                padding: EdgeInsets.only(left: 10),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 5, left: 90),
              child: Image(
                image: AssetImage('assets/plus_order.png'),
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _menuList(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 10.0),
    child: Column(
      children: [
        _menuItem(context, 'Salads', '2'),
        _menuItem(context, 'Chicken', '5'),
        _menuItem(context, 'Soups', '6'),
        _menuItem(context, 'Vegetables', '7'),
      ],
    ),
  );
}

Widget _menuItem(BuildContext context, String texto, String itemCount) {
  return Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: gris)),
    ),
    child: Column(
      children: [
        ListTile(
          title: Titulo(texto: texto, color: Colors.black, size: 17),
          trailing: Titulo(texto: itemCount, color: Colors.black, size: 17),
        ),
        sliderCards(),
      ],
    ),
  );
}

Widget _reviews(BuildContext context) {
  return Container(
    height: 145,
    padding: EdgeInsets.only(left: 20),
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 2,
      itemBuilder: (BuildContext context, index) {
        return _cardReviews();
      },
    ),
  );
}

Widget _cardReviews() {
  var lorem =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. ';
  // Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.';

  return Container(
    margin: EdgeInsets.only(top: 10),
    padding: EdgeInsets.only(left: 10, right: 10),
    width: 350,
    child: Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image(
                height: 49,
                width: 43,
                fit: BoxFit.cover,
                image: NetworkImage(
                  'https://media.istockphoto.com/id/1960974311/es/foto/muchos-productos-diferentes-en-mesa-blanca-planos-fuentes-naturales-de-serotonina.webp?a=1&b=1&s=612x612&w=0&k=20&c=RxRdXknqvuesvc5JvnZSUEubRO1rzQUX-wrW5BSAQxE=',
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Titulo(texto: 'Mike Smithson', size: 17, bold: true),
                  Titulo(texto: '54 Reviews', size: 12, color: gris),
                ],
              ),
            ),
            Spacer(),
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  color: orange,
                  width: 60,
                  height: 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '4', size: 12, color: Colors.white),
                      Icon(Icons.star, color: Colors.white, size: 14),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.only(top: 5),
          child: Titulo(
            texto: lorem,
            size: 12,
            color: gris,
            textAlign: TextAlign.left,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 5),
          child: Titulo(texto: 'See full review', size: 15, color: orange),
        ),
      ],
    ),
  );
}

Widget _yourRatings(BuildContext context) {
  return Container(
    margin: EdgeInsets.only(top: 10),
    padding: EdgeInsets.symmetric(horizontal: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 30,
                  width: 60,
                  color: orangeOpaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '1', size: 12, color: Colors.white),
                      Icon(Icons.star, color: orange, size: 14),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 30,
                  width: 60,
                  color: orangeOpaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '2', size: 12, color: Colors.white),
                      Icon(Icons.star, color: orange, size: 14),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 30,
                  width: 60,
                  color: orangeOpaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '3', size: 12, color: Colors.white),
                      Icon(Icons.star, color: orange, size: 14),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 30,
                  width: 60,
                  color: orange,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '4', size: 12, color: Colors.white),
                      Icon(Icons.star, color: Colors.white, size: 14),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 30,
                  width: 60,
                  color: orangeOpaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Titulo(texto: '5', size: 12, color: Colors.white),
                      Icon(Icons.star, color: orange, size: 14),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Container(
          margin: EdgeInsets.only(top: 10, left: 20),
          child: Titulo(
            texto: 'we would love to hear more about your experience!',
            size: 12,
            color: gris,
            textAlign: TextAlign.left,
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 10, left: 20),
          child: Titulo(
            texto: '+ Edit your review',
            size: 15,
            color: orange,
            textAlign: TextAlign.left,
          ),
        ),
      ],
    ),
  );
}
