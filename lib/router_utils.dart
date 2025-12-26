import 'package:flutter/material.dart';

import 'home_page.dart';
import 'login_page.dart';

Route<dynamic> onGenerateRoutes(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case HomePage.route:
      return MaterialPageRoute(builder: (context) => HomePage());
    case LoginPage.route:
      return MaterialPageRoute(builder: (context) => LoginPage());

    default:
      return MaterialPageRoute(builder: (context) => LoginPage());
  }
}
