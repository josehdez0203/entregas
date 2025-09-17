import 'package:entregas/src/ui/pages/collection_detail.dart';
import 'package:entregas/src/ui/pages/collections_page.dart';
import 'package:entregas/src/ui/pages/filter_page.dart';
import 'package:entregas/src/ui/pages/forgot_password.dart';
import 'package:entregas/src/ui/pages/login_page.dart';
import 'package:entregas/src/ui/pages/place_detail_page.dart';
import 'package:entregas/src/ui/pages/search_page.dart';
import 'package:entregas/src/ui/pages/sign_up/signup_page.dart';
import 'package:entregas/src/ui/pages/welcome_page.dart';
import 'package:entregas/src/ui/tabs/profile_tab/edit_profile_screen.dart';
import 'package:entregas/src/ui/tabs/tabs_page.dart';
import 'package:flutter/material.dart';

final routes = <String, WidgetBuilder>{
  'welcome': (context) => WelcomePage(),
  'login': (context) => LoginPage(),
  'signup': (context) => SignupPage(),
  'forgot-password': (context) => ForgotPassword(),
  'tabs': (context) => TabsPage(),
  'search': (context) => SearchPage(),
  'filter': (context) => FilterPage(),
  'collections': (context) => CollectionsPage(),
  'collection-detail': (context) => CollectionDetail(),
  'place-detail': (context) => PlaceDetailPage(),
  'profile-detail': (context) => EditProfileScreen(),
};
