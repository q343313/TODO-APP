


import 'dart:convert';

import 'package:ads/data/firebasedata/firebaseservices.dart';
import 'package:ads/models/notificationmodels.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class ImplementFirebase extends FirebaseServices{

  final collections = FirebaseFirestore.instance.collection("messages");
  final reference = FirebaseDatabase.instance.ref("messages");
  final lengthcollection = FirebaseFirestore.instance.collection("lenght");
  int number = 0;
  @override
  adddataincloudstore(NotificationModels notificationmdel)async{
    await collections.add(notificationmdel.toMap());
  }

  @override
  adddatainfirestore(NotificationModels notificationmdel)async{
   await reference.push().set(notificationmdel.toMap());
   print("Data add in fiesstoe realtime datanbado");
  }

  @override
  deletemessageincloud(String doc)async{
    await collections.doc(doc).delete();
  }

  @override
  deletemoremessage() {
    // TODO: implement deletemoremessage
    throw UnimplementedError();
  }

  @override
  addmessagelenght()async{
    final lengthcollection = FirebaseFirestore.instance.collection("lenght");
    final value = await lengthcollection.doc("number").get();
    print("The Total number of notification is ");
    print(value.data()!["messages"]);
    await lengthcollection.doc("number").update({"messages":value.data()!["messages"] + 1});
  }

  @override
  deleteallmessagelenght()async{
    await lengthcollection.doc("number").update({"messages":0});
  }

}