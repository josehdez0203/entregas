import 'package:entregas/src/colors/colors.dart';
import 'package:entregas/src/tabs/explore_tab.dart';
import 'package:entregas/src/tabs/fovourite_tab.dart';
import 'package:entregas/src/tabs/my_order_tab/my_order_tab.dart';
import 'package:entregas/src/tabs/profile_tab.dart';
import 'package:entregas/src/widgets/alert_dialog.dart';
import 'package:entregas/src/widgets/rounded_button.dart';
import 'package:flutter/material.dart';

class TabsPage extends StatefulWidget {
  const TabsPage({super.key});

  @override
  State<TabsPage> createState() => _TabsPageState();
}

class _TabsPageState extends State<TabsPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _pedirLocation(context);
    });
  }

  Future<void> _pedirLocation(BuildContext context) async {
    alerta(
      context,
      AssetImage('assets/location.png'),
      'Enable Your Location',
      'Please enable your location to show nearby restaurants on l',
      "Location",
      roundedButton(
        label: "Enable Location",
        radius: 20,
        color: orange,
        func: () {
          Navigator.pushNamed(context, 'signup');
        },
      ),
    );
  }

  final List<Widget> _widgetOptions = [
    ExploreTab(),
    MyOrderTab(),
    FovouriteTab(),
    ProfileTab(),
  ];

  int _selectedItem = 0;

  void _cambiaWidget(int index) {
    setState(() {
      // print(index);
      _selectedItem = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions[_selectedItem],

      bottomNavigationBar: _bottomNavigationBar(context),
    );
  }

  Widget _bottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(
      iconSize: 30,
      selectedItemColor: orange,
      unselectedItemColor: gris,
      currentIndex: _selectedItem,
      onTap: _cambiaWidget,
      showUnselectedLabels: true,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
        BottomNavigationBarItem(
          icon: Icon(Icons.assessment),
          label: 'My Order',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outlined),
          label: 'Favorite',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: 'Profile'),
      ],
    );
  }
}
