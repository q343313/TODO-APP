import 'package:ads/data/notificationdata/notificationservices.dart';
import 'package:ads/getx/notificationcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import '../../allpaths.dart';
import '../../data/firebasedata/implementsfirebase.dart';

class Homescreens extends StatefulWidget {
  const Homescreens({super.key});

  @override
  State<Homescreens> createState() => _HomescreensState();
}

class _HomescreensState extends State<Homescreens> {
  final AdsControllers adsControllers = Get.put(AdsControllers());
  final AddUserController addUserController  = Get.put(AddUserController(getIt()));
  @override
  void initState() {
    adsControllers.initializeappad();
    adsControllers.initializenavad();
    adsControllers.inirializebackadd();
    super.initState();
    addUserController.getuserdata();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo User"),
        actions: [
          notificationscreens(),
          buildchngethemebutton(context),
          builddeletebutton(addUserController),
          SizedBox(width: 10,)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 15,),
             CustomTextfield(
               label: "Search",
               hint: "Search",
               prefficicon: Icon(CupertinoIcons.search),
               controller: addUserController.searchcontroller.value,
               onChanged: (value)=>addUserController.searchuser(value.toString()),
             ),
             SizedBox(height: 20,),
             SizedBox(height: 50,
             child: ListView.builder(
               itemCount: addUserController.buttonlist.length ,
             scrollDirection: Axis.horizontal,
             padding: EdgeInsets.symmetric(vertical: 4),

             itemBuilder: (context,index){
               return Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 4.0),
                 child:  buildelevatedbutton(context, addUserController, index)
               );
             },),).animate()
                 .fade(duration: 500.ms)
                 .scale(delay: 800.ms),
              SizedBox(height: 20,),
              adswidget(adsControllers),
              SizedBox(height: 10,),
              buildmultiplescreen(addUserController),
            ],
          ),
        ),
      ),
      floatingActionButton: buildfloatingaction(context,adsControllers)
    );
  }
}



Widget notificationscreens(){
final collection = ImplementFirebase().lengthcollection.snapshots();
  return StreamBuilder(stream:collection ,
      builder: (context,snapshot){
        if(snapshot.connectionState == ConnectionState.waiting){
          print("Wait for data");
          return IconButton(onPressed: (){
            navigationkey.currentState!.pushNamed(RouteNames.notification);
          }, icon: Icon(Icons.notifications));
        }else{
          final value= snapshot.data!.docs[0]["messages"];
          return value == 0?  IconButton(onPressed: (){
            navigationkey.currentState!.pushNamed(RouteNames.notification);
          }, icon: Icon(Icons.notifications)): Stack(children:[
            IconButton(onPressed: (){
              navigationkey.currentState!.pushNamed(RouteNames.notification);
            }, icon: Icon(Icons.notifications)
            ),
            Positioned(
                top: 2,
                right: 4,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.green.shade300,
                  child: Center(
                    child: Text("${value}",style: TextStyle(fontSize: 15,fontFamily: "body_c",color: Colors.white),),
                  ),
                ))
          ]);
        }
      });

}




