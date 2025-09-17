import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/favorites_card.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class FovouriteTab extends StatelessWidget {
  const FovouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgGray,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            leading: Text(''),
            backgroundColor: Colors.white,
            title: Titulo(texto: 'My fovourites', size: 17),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    cardFavorites(
                      context: context,
                      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                      image: NetworkImage(
                        'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      ),
                      title: "Andy & Cindy's Diner",
                      subtitle: '87 aquiles serdan',
                      review: '257',
                      ratings: '4.2',
                      isFavourite: true,
                      buttonText: 'Free delivery',
                    ),
                    cardFavorites(
                      context: context,
                      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                      image: NetworkImage(
                        'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                      ),
                      title: "Andy & Cindy's Diner",
                      subtitle: '87 aquiles serdan',
                      review: '257',
                      ratings: '4.2',
                      isFavourite: false,
                      buttonText: 'Free delivery',
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
