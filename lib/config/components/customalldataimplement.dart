

import 'package:ads/config/components/updateduserdata.dart';
import 'package:ads/views/homepage/detailscreens.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../allpaths.dart';

class AllUserData extends StatelessWidget {
   AllUserData({super.key,required this.addUserController,required this.userdata,required this.listname});
  final AddUserController addUserController;
  final List userdata;
  final String listname;
   AdsControllers adsControllers = Get.put(AdsControllers());

  @override
  Widget build(BuildContext context) {
    return  Expanded(
      child: Obx((){
        if(addUserController.loading.value){
          return Center(child: CircularProgressIndicator(color: Colors.blue,));
        }else{
          if(userdata.isEmpty){
            return Center(
              child:Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.nosign,size: 40,color: Colors.red,),
                  SizedBox(height: 15,),
                  AutoSizeText("No ${listname} Exists",minFontSize: 17,maxFontSize: 25,style: TextStyle(fontSize: Get.width * 0.025,fontFamily: "title"),),
                ],
              )
            ).animate()
                .fade(duration: 200.ms)
                .scale(delay: 400.ms);
          }else{
            return  ListView.builder(itemCount: userdata.length,
              itemBuilder: (context,index){
                final user = userdata[index];
                return Dismissible(
                  key: ValueKey(user.userid.toString()),
                  onDismissed: (value){
                    addUserController.deleteuser(user.userid);
                  },
                  child: Card(
                    color: Theme.of(context).brightness == Brightness.light
                    ? AppColors.contlightmode
                    : Colors.white10,
                    child: ListTile(
                        onTap: (){
                          addUserController.hidevisible();
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Detailscreens(todoModels: user,adsControllers:adsControllers ,)));
                        },
                        onLongPress: ()=>addUserController.showvisible(),
                        leading: InkWell(
                          onTap: (){
                            showDialog(context: context,
                                builder: (context){
                              return AlertDialog(
                                backgroundColor: AppColors.contlightmode,
                                content:
                                      Container(
                                        width: 400,
                                        height: 300,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(image: FileImage(File(user.userimages)),fit: BoxFit.cover)
                                        ),
                                      ),

                              );
                                });
                            addUserController.searchcontroller.value.clear();
                          },
                          child: CircleAvatar(
                            backgroundImage:FileImage(File(user.userimages)) ,
                          ),
                        ),
                        title: AutoSizeText(
                          user.username.toString(),
                          minFontSize: 15,
                          maxFontSize: 23,
                          style: TextStyle(
                              fontFamily: "title",fontSize: Get.width * 0.025
                          ),),
                        subtitle: AutoSizeText(
                          user.email.toString(),
                          minFontSize: 17,
                          maxFontSize: 23,
                          style: TextStyle(
                              fontFamily: "body_p",fontSize: Get.width * 0.025
                          ),),
                        trailing: Obx(()=>Visibility(
                            visible: addUserController.visible.value,
                            child:Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(onPressed: (){
                                  updateuserdialog(context,user,addUserController);
                                  addUserController.hidevisible();
                                }, icon: Icon(Icons.edit)),
                                Checkbox(
                                    value: addUserController.deletedlist.contains(user.userid),
                                    onChanged: (vle)=>addUserController.addvalueindeletedlist(user.userid)
                                ),
                              ],
                            ) ),)
                    ),
                  ).animate()
                      .fade(duration: 300.ms)
                      .scale(delay: 400.ms),
                );
              },
            );
          }
        }
      }),
    );
  }
}