


import 'dart:convert';

import 'package:ads/data/firebasedata/implementsfirebase.dart';
import 'package:ads/data/notificationdata/notificationservices.dart';
import 'package:ads/getx/notificationcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../allpaths.dart';

class Notificationsscreens extends StatefulWidget {
  const Notificationsscreens({super.key});

  @override
  State<Notificationsscreens> createState() => _NotificationsscreensState();
}

class _NotificationsscreensState extends State<Notificationsscreens> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ImplementFirebase().deleteallmessagelenght();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20,),
                buildnotifiationwidget(context)
            ],
          ),
        ),
      ),
    );
  }
}


Widget buildmessagelistile({required String title,required String body,required String dtetime,required Map<String,dynamic>data}){
  return ListTile(
    leading: CircleAvatar(
      backgroundImage: AssetImage("assets/image/todo.png"),
    ),
    onTap: (){
     Get.back();
    },
    title: Wrap(
      children: [
        AutoSizeText(title,minFontSize: 18,maxFontSize: 26,style: TextStyle(fontFamily: "title",fontSize: Get.width * 0.025),),
        SizedBox(width: 8,),
        AutoSizeText(dtetime,maxFontSize: 18,minFontSize: 13,style: TextStyle(fontFamily: "body_c",fontSize: Get.width * 0.025),),
      ],
    ),
    subtitle: AutoSizeText(body,style: TextStyle(fontFamily: "body_p",fontSize: Get.width * 0.025),maxFontSize: 20,minFontSize: 18,),
  );
}
Widget builddissmisbale(message,BuildContext context){
  return  Dismissible(
    key: ValueKey(message.id.toString()),
    onDismissed: (value){
      ImplementFirebase().deletemessageincloud(message.id);
    },
    child: Card(
      color: Theme.of(context).brightness == Brightness.dark
      ? AppColors.contdarkmode
      : AppColors.contlightmode,
      child: buildmessagelistile(
        data: message["data"],
          title: message["title"],
          body: message["body"],
          dtetime: message["datetime"].toString().substring(0,16)),
      
    ),
  );
}

Widget buildnotifiationwidget(BuildContext context){
  final collection = ImplementFirebase().collections.snapshots();
  return Expanded(child: StreamBuilder(
      stream: collection,
      builder: (context,snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(
            child: CupertinoActivityIndicator(color: Colors.white,),
          );
        }else if(!snapshot.hasData){
          return Center(child: AutoSizeText("No Notification Exists"));
        }else if(snapshot.hasError){
          return Center(child: Text(snapshot.error.toString()),);
        }else{
          return ListView.builder(itemCount: snapshot.data!.docs.length,
            itemBuilder: (context,index){
              final message  = snapshot.data!.docs[index];
              return builddissmisbale(message,context);
            }, );
        }
      }));
}