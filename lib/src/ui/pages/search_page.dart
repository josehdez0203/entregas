import 'package:card_swiper/card_swiper.dart';
import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/card_horizontal.dart';
import 'package:entregas/src/ui/widgets/card_vertical.dart';
import 'package:entregas/src/ui/widgets/headers_text.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.close, color: Colors.black, size: 40),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      child: Titulo(
                        padding: EdgeInsets.only(top: 10),
                        texto: "Search",
                        color: Colors.black,
                        size: 30,
                        bold: true,
                      ),
                    ),
                    _searchWidget(context),
                    headerText(header: 'Recent search', action: 'Clear all'),
                    _sliderRecentSearch(context),
                    headerText(header: 'Recommend for you', action: ""),
                    cardHorizontal(
                      context: context,
                      // padding: EdgeInsets.only(left: 20),
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
                      ),
                      title: "Andy & Cindy's Diner",
                      subtitle: "87 Botsford Circle Apt",
                      review: "4.8",
                      ratings: "235",
                    ),
                    cardHorizontal(
                      context: context,
                      // padding: EdgeInsets.only(left: 20),
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
                      ),
                      title: "Andy & Cindy's Diner",
                      subtitle: "87 Botsford Circle Apt",
                      review: "4.8",
                      ratings: "235",
                    ),
                    cardHorizontal(
                      context: context,
                      // padding: EdgeInsets.only(left: 20),
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
                      ),
                      title: "Andy & Cindy's Diner",
                      subtitle: "87 Botsford Circle Apt",
                      review: "4.8",
                      ratings: "235",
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

Widget _searchWidget(BuildContext context) {
  return Container(
    margin: EdgeInsets.only(top: 20),
    height: 40,
    padding: EdgeInsets.only(left: 5),
    decoration: BoxDecoration(
      color: gris,
      borderRadius: BorderRadius.circular(20),
    ),
    child: TextField(
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, color: bgGray),
        contentPadding: EdgeInsets.only(top: 5),
        hintText: 'Search',
        border: OutlineInputBorder(borderSide: BorderSide.none),
      ),
    ),
  );
}

Widget _sliderRecentSearch(BuildContext context) {
  return Container(
    // padding: EdgeInsets.symmetric(horizontal: 10),
    // margin: EdgeInsets.all(5),
    // alignment: Alignment.center,
    height: 190,
    child: Swiper(
      itemCount: 4,
      layout: SwiperLayout.DEFAULT,
      scrollDirection: Axis.horizontal,
      itemBuilder: (BuildContext context, index) {
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, index) {
            return cardVertical(
              context: context,
              width: 160,
              height: 120,
              title: "Andy & Cindy's Diner",
              subtitle: '87 Botford Circle Apt',
              image: NetworkImage(
                "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
              ),
            );
          },
        );
      },
    ),
  );
}

// Widget _sliderCards(BuildContext context) {
//   return Container(
//     padding: EdgeInsets.symmetric(horizontal: 10),
//     alignment: Alignment.center,
//     height: 190,
//     child: CardSwiper(
//       padding: EdgeInsets.all(10),
//       scale: 1,
//       // controller: controller,
//       numberOfCardsDisplayed: 3,
//       cardsCount: 4,
//       maxAngle: 0,
//       backCardOffset: const Offset(130, 0),
//       allowedSwipeDirection: AllowedSwipeDirection.only(left: true),
//       cardBuilder: (context, index, percentThresholdX, percentThresholdY) =>
//           cardVertical(
//             context: context,
//             width: 160,
//             height: 120,
//             title: "Andy & Cindy's Diner",
//             subtitle: '87 Botford Circle Apt',
//             image: NetworkImage(
//               "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
//             ),
//           ),
//     ),
//   );
// }
