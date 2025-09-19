


import 'package:ads/models/notificationmodels.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

abstract class FirebaseServices {

  adddatainfirestore(NotificationModels notificationmdel);
  adddataincloudstore(NotificationModels notificationmdel);
  deletemessageincloud(String doc);
  deletemoremessage();
  addmessagelenght();
  deleteallmessagelenght();


}