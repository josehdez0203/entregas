import 'package:card_swiper/card_swiper.dart';
import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/card_horizontal.dart';
import 'package:entregas/src/ui/widgets/card_vertical.dart';
import 'package:entregas/src/ui/widgets/headers_text.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class ExploreTab extends StatefulWidget {
  const ExploreTab({super.key});

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  final CardSwiperController controller = CardSwiperController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              _topBar(context),
              Titulo(
                texto: 'Discover new places',
                color: Colors.black,
                size: 30,
                bold: true,
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              ),
              _sliderCards(context),
              // _headers(context, "Popular this week", 'Show all'),
              headerText(header: 'Popular this week', action: 'Show all'),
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
                buttonText: "Delivery",
              ),
              cardHorizontal(
                context: context,
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
                ),
                title: "Andy & Cindy's Diner",
                subtitle: "87 Botsford Circle Apt",
                review: "4.8",
                ratings: "235",
                buttonText: "Delivery",
              ),
              cardHorizontal(
                context: context,
                image: NetworkImage(
                  "https://images.unsplash.com/photo-1754942668740-8a815525cf2b?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxmZWF0dXJlZC1waG90b3MtZmVlZHw0fHx8ZW58MHx8fHx8",
                ),
                title: "Andy & Cindy's Diner",
                subtitle: "87 Botsford Circle Apt",
                review: "4.8",
                ratings: "235",
                buttonText: "Delivery",
              ),

              headerText(
                header: "Collections",
                action: "Show all",
                func: () => Navigator.pushNamed(context, 'collections'),
              ),
              _sliderCollections(context),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _sliderCards(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      alignment: Alignment.center,
      width: 200,
      height: 226,
      child: Swiper(
        itemCount: 4,
        layout: SwiperLayout.DEFAULT,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, index) => ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (BuildContext context, index) => GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, 'place-detail');
            },
            child: cardVertical(
              context: context,
              width: 200,
              height: 150,
              title: "Andy & Cindy's Diner",
              subtitle: "87 Botsford Circle apt",
              image: NetworkImage(
                'https://images.unsplash.com/photo-1682622110419-b671026a4536?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8d2FybSUyMGVnZ3N8ZW58MHwxfDB8fHww',
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget _tarjeta(BuildContext context) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Image(
//           width: 200,
//           height: 250,
//           // fit: BoxFit.cover,
//           image: NetworkImage(
//             'https://images.unsplash.com/photo-1682622110419-b671026a4536?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8d2FybSUyMGVnZ3N8ZW58MHwxfDB8fHww',
//           ),
//         ),
//       ),
//       Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Container(
//             margin: EdgeInsets.only(top: 10),
//             child: Text(
//               "Andy & Cindy's Diner",
//               style: TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 17,
//               ),
//             ),
//           ),
//           Text(
//             "87 Botsford Circle apt",
//             style: TextStyle(
//               color: Colors.black,
//               fontWeight: FontWeight.bold,
//               fontSize: 13,
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.star, color: amarillo, size: 16),
//               Text(
//                 "4.8",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 13,
//                 ),
//               ),
//               SizedBox(width: 10),
//               Text(
//                 "233 ratings",
//                 style: TextStyle(
//                   color: gris,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 13,
//                 ),
//               ),
//               SizedBox(
//                 width: 70,
//                 height: 18,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: amarillo,
//                     padding: EdgeInsets.symmetric(horizontal: 5),
//                   ),
//                   onPressed: () {},
//                   child: Text('Delivery', style: TextStyle(fontSize: 11)),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ],
//   );
// }

Widget _topBar(BuildContext context) {
  return Row(
    children: [
      GestureDetector(
        onTap: () => Navigator.pushNamed(context, 'search'),
        child: Container(
          width: 310,
          padding: EdgeInsets.all(10),
          margin: EdgeInsets.only(left: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Color.fromRGBO(234, 236, 239, 1)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(Icons.search, size: 20, color: gris),
              Container(
                margin: EdgeInsets.only(left: 5),
                child: Text(
                  'Search',
                  style: TextStyle(color: gris, fontSize: 17),
                ),
              ),
            ],
          ),
        ),
      ),
      Container(
        width: 45,
        height: 45,
        margin: EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: Color.fromRGBO(209, 209, 214, 1),
          borderRadius: BorderRadius.circular(30),
        ),
        child: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, "filter");
          },

          color: Colors.white,
          icon: Icon(Icons.filter_list, size: 30),
        ),
      ),
    ],
  );
}

// Widget _headers(BuildContext context, String textHeaders, String textAction) {
//   return Row(
//     children: [
//       Container(
//         alignment: Alignment.centerLeft,
//         child: Titulo(
//           padding: EdgeInsets.only(top: 20, left: 10, right: 10),
//           texto: textHeaders,
//           color: Colors.black,
//           size: 20,
//           bold: true,
//         ),
//       ),
//       Spacer(),
//       GestureDetector(
//         onTap: () {},
//         child: Row(
//           children: [
//             Text(
//               textAction,
//               style: TextStyle(
//                 color: Colors.black,
//                 fontSize: 15,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             Icon(Icons.play_arrow),
//           ],
//         ),
//       ),
//     ],
//   );
// }
//
// Widget _populares(BuildContext context, String photo) {
//   return Column(
//     children: [
//       Container(
//         padding: EdgeInsets.symmetric(vertical: 10),
//         child: Row(
//           children: [
//             ClipRRect(
//               child: Image(
//                 width: 80,
//                 height: 80,
//                 image: NetworkImage(photo),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             Container(
//               padding: EdgeInsets.only(left: 20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Titulo(
//                     padding: EdgeInsets.only(top: 10),
//                     texto: "Andy & Cindy's Diner",
//                     color: Colors.black,
//                     size: 17,
//                     bold: true,
//                   ),
//                   Container(
//                     child: Text(
//                       'Direccion 1232456',
//                       style: TextStyle(
//                         color: gris,
//                         fontWeight: FontWeight.w500,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.star, color: amarillo, size: 16),
//                       Text(
//                         "4.8",
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 13,
//                         ),
//                       ),
//                       SizedBox(width: 10),
//                       Text(
//                         "233 ratings",
//                         style: TextStyle(
//                           color: gris,
//                           fontWeight: FontWeight.w500,
//                           fontSize: 13,
//                         ),
//                       ),
//                       Container(
//                         width: 100,
//                         height: 18,
//                         padding: EdgeInsets.only(left: 10),
//                         child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: amarillo,
//                             padding: EdgeInsets.symmetric(horizontal: 5),
//                           ),
//                           onPressed: () {},
//                           child: Text(
//                             'Delivery',
//                             style: TextStyle(fontSize: 11),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ],
//   );
// }

Widget _sliderCollections(BuildContext context) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20),
    alignment: Alignment.center,
    // color: Colors.red,
    height: 180,
    child: Swiper(
      layout: SwiperLayout.DEFAULT,
      scrollDirection: Axis.horizontal,
      itemCount: 4,
      itemBuilder: (BuildContext context, index) => ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, index) =>
            _tarjetaCollection(context),
      ),
    ),
  );
}

Widget _tarjetaCollection(BuildContext context) {
  return Container(
    margin: EdgeInsets.all(10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(5),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image(
              width: 300,
              height: 150,
              fit: BoxFit.cover,
              image: NetworkImage(
                'https://images.unsplash.com/photo-1682622110419-b671026a4536?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8d2FybSUyMGVnZ3N8ZW58MHwxfDB8fHww',
              ),
            ),
          ),
        ),
        // Column(
        //   mainAxisAlignment: MainAxisAlignment.start,
        //   children: [
        //     Container(
        //       margin: EdgeInsets.only(top: 10),
        //       child: Text(
        //         "Andy & Cindy's Diner",
        //         style: TextStyle(
        //           color: Colors.black,
        //           fontWeight: FontWeight.bold,
        //           fontSize: 17,
        //         ),
        //       ),
        //     ),
        //     Text(
        //       "87 Botsford Circle apt",
        //       style: TextStyle(
        //         color: Colors.black,
        //         fontWeight: FontWeight.bold,
        //         fontSize: 13,
        //       ),
        //     ),
        //     Row(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         Icon(Icons.star, color: amarillo, size: 16),
        //         Text(
        //           "4.8",
        //           style: TextStyle(
        //             color: Colors.black,
        //             fontWeight: FontWeight.w500,
        //             fontSize: 13,
        //           ),
        //         ),
        //         SizedBox(width: 10),
        //         Text(
        //           "233 ratings",
        //           style: TextStyle(
        //             color: gris,
        //             fontWeight: FontWeight.w500,
        //             fontSize: 13,
        //           ),
        //         ),
        //         SizedBox(
        //           width: 70,
        //           height: 18,
        //           child: ElevatedButton(
        //             style: ElevatedButton.styleFrom(
        //               backgroundColor: amarillo,
        //               padding: EdgeInsets.symmetric(horizontal: 5),
        //             ),
        //             onPressed: () {},
        //             child: Text('Delivery', style: TextStyle(fontSize: 11)),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ],
        // ),
      ],
    ),
  );
}
