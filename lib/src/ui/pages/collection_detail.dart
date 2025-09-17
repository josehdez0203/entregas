import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/favorites_card.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class CollectionDetail extends StatelessWidget {
  const CollectionDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(255, 255, 255, 1.0),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: orange,
            expandedHeight: 230,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  Image(
                    width: MediaQuery.of(context).size.width,
                    fit: BoxFit.cover,
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8Zm9vZHxlbnwwfHwwfHx8MA%3D%3D',
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: fondotrans,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    // width: 165,
                    // height: 190,
                  ),
                  Center(
                    child: Titulo(
                      textAlign: TextAlign.center,
                      texto: 'Asia \n Restaurant',
                      color: Colors.white,
                      size: 35,
                      bold: true,
                    ),
                  ),
                ],
              ),
            ),
            leading: backButton(context, Colors.white),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      child: Titulo(
                        padding: EdgeInsets.only(left: 10, top: 20),
                        texto: '128 places',
                        color: Colors.black,
                        size: 17,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    Column(
                      children: [
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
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
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '257',
                          ratings: '4.2',
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                        cardFavorites(
                          context: context,
                          margin: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 5,
                          ),
                          image: NetworkImage(
                            'https://plus.unsplash.com/premium_photo-1663858367001-89e5c92d1e0e?q=80&w=830&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                          ),
                          title: "Andy & Cindy's Diner",
                          subtitle: '87 aquiles serdan',
                          review: '4.2',
                          ratings: '257',
                          isFavourite: true,
                          buttonText: 'Free delivery',
                        ),
                      ],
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
