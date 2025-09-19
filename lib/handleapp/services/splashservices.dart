


import 'package:ads/config/route/routenames.dart';
import 'package:flutter/cupertino.dart';

class SpalshServices {
  static changescreen(BuildContext context)async{
    await Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacementNamed(context, RouteNames.homescreens);
    });
  }
}