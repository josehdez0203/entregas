import 'package:entregas/src/pages/collection_detail.dart';
import 'package:entregas/src/pages/collections_page.dart';
import 'package:entregas/src/pages/filter_page.dart';
import 'package:entregas/src/pages/forgot_password.dart';
import 'package:entregas/src/pages/login_page.dart';
import 'package:entregas/src/pages/place_detail_page.dart';
import 'package:entregas/src/pages/signup_page.dart';
import 'package:entregas/src/pages/welcome_page.dart';
import 'package:entregas/src/tabs/tabs_page.dart';
import 'package:flutter/material.dart';

import '../pages/search_page.dart';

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
};
