import 'package:entregas/src/ui/colors/colors.dart';
import 'package:entregas/src/ui/tabs/profile_tab/avatar_view.dart';
import 'package:entregas/src/ui/tabs/profile_tab/textfield_view.dart';
import 'package:entregas/src/ui/utils/box_decoration_shadow.dart';
import 'package:entregas/src/ui/utils/screen_size.dart';
import 'package:entregas/src/ui/widgets/back_button.dart';
import 'package:entregas/src/ui/widgets/titulo.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Size screen = screenSize(context);

    return Scaffold(
      backgroundColor: bgGray,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Titulo(texto: 'Edit Profile', size: 17),
        elevation: 0.4,
        leading: backButton(context, Colors.black),
        actions: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.only(top: 20, right: 15),
              child: Titulo(texto: 'Done', size: 14, color: orange),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.only(
                  top: screen.height * 0.1,
                  left: 15,
                  right: 15,
                ),
                width: screen.width,
                height: screen.height * 0.65,
                decoration: createBoxShadow(),
                child: Column(
                  children: [
                    Transform.translate(
                      offset: Offset(0, -60),
                      child: AvatarView(
                        avatarImage:
                            'https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D',
                      ),
                    ),
                    TextfieldView(),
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
