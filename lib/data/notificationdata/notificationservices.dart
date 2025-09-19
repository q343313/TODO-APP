


import 'dart:convert';
import 'dart:math';

import 'package:ads/allpaths.dart';
import 'package:ads/data/firebasedata/implementsfirebase.dart';
import 'package:ads/getx/notificationcontroller.dart';
import 'package:ads/models/notificationmodels.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class NotificationServices {

  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin  = FlutterLocalNotificationsPlugin();

  void init(){
    AndroidInitializationSettings androidInitializationSettings = AndroidInitializationSettings("@mipmap/ic_launcher");
    DarwinInitializationSettings darwinInitializationSettings = DarwinInitializationSettings();
    InitializationSettings initializationSettings = InitializationSettings(
      android: androidInitializationSettings,
      iOS: darwinInitializationSettings
    );
    flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse respone){
        if(respone.payload != null && respone.payload!.isNotEmpty){
          final Map<String,dynamic>mappayload = jsonDecode(respone.payload!);
          handlemessage(mappayload);
        }
      }
    );
  }
  Future<void>getpermission()async{
    NotificationSettings notificationSettings = await firebaseMessaging.requestPermission(
      sound: true,
      provisional: true,
      providesAppNotificationSettings: true,
      criticalAlert: true,
      carPlay: true,
      badge: true,
      announcement: true,
      alert: true
    );
  }
  void firebaseinit()async{
    FirebaseMessaging.onMessage.listen((message){
      print(message.notification!.title.toString());
      print(message.notification!.body.toString());
      shownotification(message);
      ImplementFirebase().addmessagelenght();
     NotificationModels notificationModels =  notiicaitonmodels(message);
      ImplementFirebase().adddataincloudstore(notificationModels);
      ImplementFirebase().adddatainfirestore(notificationModels);
    });
  }
  Future<String>getservertoken()async{
    String?token = await firebaseMessaging.getToken();
    return token!;
  }
  onrefreashtoken()async{
    firebaseMessaging.onTokenRefresh.listen((val)=>print(val));
  }
  Future<void>shownotification(RemoteMessage message)async{
    AndroidNotificationChannel androidNotificationChannel = AndroidNotificationChannel("my_channel_id", "Mt Channel id",importance: Importance.min);
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
        androidNotificationChannel.id.toString(),
        androidNotificationChannel.name.toString(),
      importance: Importance.high,
      priority: Priority.high,
      ticker: "ticker",
      icon: "@mipmap/ic_launcher",
    );
    DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentSound: true,
      presentBanner: true,
      presentAlert: true
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails
    );
    int id = Random().nextInt(1000);
    String payload= jsonEncode(message.data);
    flutterLocalNotificationsPlugin.show(id, message.notification!.title
        , message.notification!.body, notificationDetails,payload: payload);
  }

  Future<void>handlemessage(Map<String,dynamic>payload)async{
    if(payload["next"] == "message"){
   // Get.offAndToNamed(RouteNames.homescreens);
    }
  }

  Future<void>backgroundmessage()async{
    RemoteMessage ?message =await firebaseMessaging.getInitialMessage();
    if(message != null){
      ImplementFirebase().addmessagelenght();
      handlemessage(message.data);
      NotificationModels notificationModels =  notiicaitonmodels(message);
      ImplementFirebase().adddataincloudstore(notificationModels);
      ImplementFirebase().adddatainfirestore(notificationModels);
    }
  }

  Future<void>simplenotification({
    required String title,
    required String body,
    Map<String,dynamic>?payload,
    AndroidNotificationCategory?categry,

})async{
    AndroidNotificationChannel androidNotificationChannel = AndroidNotificationChannel("my_channel_id", "Mt Channel id",importance: Importance.min);
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      androidNotificationChannel.id.toString(),
      androidNotificationChannel.name.toString(),
      importance: Importance.high,
      priority: Priority.high,
      ticker: "ticker",
      icon: "@mipmap/ic_launcher",
      category: categry,
      playSound: true,
      channelShowBadge: true,
      autoCancel: true,
      enableLights: true,

    );
    DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
        presentSound: true,
        presentBanner: true,
        presentAlert: true
    );

    NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails,
        iOS: darwinNotificationDetails
    );
    int id = Random().nextInt(1000);
    flutterLocalNotificationsPlugin.show(id, title
        , body,
      notificationDetails,
      payload: jsonEncode(payload),
    );
  }

  NotificationModels notiicaitonmodels(RemoteMessage message){
    return NotificationModels(
        data: message.data,
        title: message.notification!.title.toString(),
        body: message.notification!.body.toString()
        , datetime: message.sentTime.toString());
  }
}