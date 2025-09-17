import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class CollectionsPage extends StatelessWidget {
  const CollectionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            title: Titulo(texto: 'Collections ', color: Colors.black, size: 17),
            leading: Builder(
              builder: (context) {
                return backButton(context, Colors.black);
              },
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(left: 10),
            sliver: SliverGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              children: [
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
                _card(context),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _card(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.pushNamed(context, 'collection-detail');
    },
    child: Stack(
      alignment: Alignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image(
            height: 190,
            width: 165,
            fit: BoxFit.cover,
            image: NetworkImage(
              'https://images.unsplash.com/photo-1484723091739-30a097e8f929?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fGZvb2R8ZW58MHx8MHx8fDA%3D',
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: fondotrans,
            borderRadius: BorderRadius.circular(10),
          ),
          width: 165,
          height: 190,
        ),
        Container(
          alignment: Alignment.center,
          margin: EdgeInsets.only(bottom: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Titulo(
                texto: 'Asia',
                color: Colors.white,
                size: 17,
                bold: true,
                padding: EdgeInsets.zero,
              ),
              Titulo(texto: '128 places', color: Colors.white, size: 15),
            ],
          ),
        ),
      ],
    ),
  );
}
