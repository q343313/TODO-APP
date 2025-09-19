

import 'package:ads/config/domains/appthemes.dart';
import 'package:ads/config/route/route.dart';
import 'package:ads/config/route/routenames.dart';
import 'package:ads/data/notificationdata/notificationservices.dart';
import 'package:ads/data/sqldatabase/userdatabase.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'data/firebasedata/implementsfirebase.dart';
import 'firebase_options.dart';
import 'models/notificationmodels.dart';

GetIt getIt = GetIt.instance;
final GlobalKey<NavigatorState>navigationkey = GlobalKey<NavigatorState>();
void main()async{
  injections();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  MobileAds.instance.initialize();
  // apna test device id add karo (release ke liye safe hai)
  RequestConfiguration configuration = RequestConfiguration(
    testDeviceIds: ["A3CEDA64FFA02EC0B2E89E01E78EA123"],
  );
  MobileAds.instance.updateRequestConfiguration(configuration);
  FirebaseMessaging.onBackgroundMessage(backgroundmessage);
  FirebaseMessaging.onMessageOpenedApp.listen((message){
    ImplementFirebase().addmessagelenght();
    NotificationServices().handlemessage(message.data);

  });
  runApp(MyApp());
}
@pragma('vm:entry-point')
Future<void>backgroundmessage(RemoteMessage message)async{
  ImplementFirebase().addmessagelenght();
  NotificationServices().handlemessage(message.data);

  NotificationModels notificationModels =  NotificationModels(
      data: message.data,
      title: message.notification!.title.toString()
      , body: message.notification!.body.toString(),
      datetime: message.sentTime.toString());
  ImplementFirebase().adddataincloudstore(notificationModels);
  ImplementFirebase().adddatainfirestore(notificationModels);
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      navigatorKey: navigationkey,
      debugShowCheckedModeBanner: false,
      title: "Todo App",
      theme: AppThemes.lightthemedata,
      darkTheme: AppThemes.darkthemedata,
      initialRoute: RouteNames.splashscreen,
      onGenerateRoute: Routes.generateroute,
    );
  }
  
}

injections(){
  getIt.registerLazySingleton<UserDataBase>(()=>UserDataBase());
}