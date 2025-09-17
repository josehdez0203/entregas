import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [_header(context), _contentBlock()]),
    );
  }
}

Widget _contentBlock() {
  return Container(
    padding: EdgeInsets.all(10),
    child: Column(
      children: [
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/noti.png'),
          ),
          title: Titulo(texto: 'Notifications', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/payicon.png'),
          ),
          title: Titulo(texto: 'Payment methods', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/rewardicon.png'),
          ),
          title: Titulo(texto: 'History', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/promoicon.png'),
          ),
          title: Titulo(texto: 'My promo code', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        SizedBox(height: 20),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/settingicon.png'),
          ),
          title: Titulo(texto: 'Settings', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/inviteicon.png'),
          ),
          title: Titulo(texto: 'Invite Friends', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/helpicon.png'),
          ),
          title: Titulo(texto: 'Help center', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
        ListTile(
          leading: Image(
            height: 29,
            width: 29,
            image: AssetImage('assets/abouticon.png'),
          ),
          title: Titulo(texto: 'About Us', size: 17),
          trailing: Icon(Icons.chevron_right, color: gris),
        ),
      ],
    ),
  );
}

Widget _header(BuildContext context) {
  return GestureDetector(
    onTap: () => Navigator.pushNamed(context, 'profile-detail'),
    child: Container(
      height: 250,
      color: bgGray,
      padding: EdgeInsets.all(50),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D',
            ),
            radius: 50,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(left: 20),
                child: Row(
                  children: [
                    Titulo(texto: 'Cameron Cook', size: 20),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.chevron_right, color: gris),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 20),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    backgroundColor: Colors.pinkAccent,
                  ),
                  child: Row(
                    children: [
                      Image(
                        image: AssetImage('assets/crown.png'),
                        width: 16,
                        height: 16,
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 5),
                        child: Titulo(
                          texto: 'VIP Member',
                          size: 11,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
