

import 'package:ads/allpaths.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../getx/addusercontroller.dart';
import '../../getx/imagecontrollers.dart';
import '../../models/todomodels.dart';
import 'customtextfield.dart';
import 'customwidgets.dart';

Future<void>updateuserdialog(BuildContext context,TodoModels todomodel,AddUserController addUserController){
  final ImageController imageController = Get.put(ImageController());
  return showDialog(context: context, builder: (context){
    addUserController.emailcontroller.value.text = todomodel.email.toString();
    addUserController.usernamecontroller.value.text = todomodel.username.toString();
    addUserController.selectedgender = todomodel.gender;
    addUserController.selectedvalue = todomodel.usercategry;
    addUserController.phonecontroller.value.text = todomodel.phone;
    addUserController.countrycode.value = todomodel.contrycode;
    addUserController.addresscontroller.value.text = todomodel.useraddress;
    addUserController.userbiocontroller.value.text  = todomodel.bio;
    return AlertDialog(
      title: Text("Update user",style: TextStyle(fontSize: 20,fontFamily: "heading"),),
      content: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10,),
            buildimagewidget(addUserController, imageController, context, todomodel.userimages),
            const SizedBox(height: 25),
            Container(
              height: 300,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    CustomTextfield(label: "Username",hint: "userName",controller: addUserController.usernamecontroller.value,),
                    const SizedBox(height: 12),
                    buildemailwiget(addUserController.emailcontroller.value),
                    const SizedBox(height: 12),
                    builduserother(addUserController),
                    SizedBox(height: 12,),
                    buildphonetext(addUserController, context),
                    const SizedBox(height: 12),
                    buildaddresswidgtet(addUserController.addresscontroller.value),
                    const SizedBox(height: 12),
                    buildbiowidgtet(addUserController.userbiocontroller.value),
                    SizedBox(height: 12,),
                  ],
                ).animate()
                    .fade(duration: 500.ms)
                    .scale(delay: 800.ms),
              ),
            )
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: ()=>Navigator.pop(context),
            child: Text("Cancel",style: TextStyle(fontFamily: "title",fontSize: 15),)),

        TextButton(onPressed: (){
          addUserController.updateuserdata(todomodel);
          addUserController.resetuserdata();
          imageController.deleteimage();

        },
            child: Text("Update",style: TextStyle(fontFamily: "title",fontSize: 15),)),
      ],
    );
  });
}