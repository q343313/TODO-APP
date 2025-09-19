

import 'package:ads/config/route/routenames.dart';
import 'package:ads/views/homepage/homescreens.dart';
import 'package:ads/views/notificationscreens/notificationsscreens.dart';
import 'package:ads/views/splashscreens/splashscreens.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Routes {
  static Route<dynamic>generateroute(RouteSettings setting){
    switch(setting.name){
      case RouteNames.splashscreen:
        return MaterialPageRoute(builder: (_)=>SplashScreen());
      case RouteNames.homescreens:
        return MaterialPageRoute(builder: (_)=>Homescreens());
      case RouteNames.notification:
        return MaterialPageRoute(builder: (_)=>Notificationsscreens());
      case _:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("No Route Found")
                ],
              ),
            ),
          );
        });
    }
  }
}