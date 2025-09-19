



import 'package:ads/allpaths.dart';
import 'package:ads/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../getx/addusercontroller.dart';
import '../../getx/imagecontrollers.dart';
import '../../views/homepage/homescreens.dart';
import 'customwidgets.dart';

Future addUserDataDialog(BuildContext context) {
  final ImageController imageController = Get.put(ImageController());
  final AddUserController addUserController = Get.put(AddUserController(getIt()));
  final formkey = GlobalKey<FormState>();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true, // keyboard adjust ke liye zaroori
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
    ),
    builder: (context)=>buildaddusersheet(Column(
      children: [
        const SizedBox(height: 20),
        buildtitle(),
        const SizedBox(height: 20),
        buildimagewidget(addUserController, imageController, context,""),
        Container(
          height: 500,
          child: SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 20, // keyboard ke liye extra space
              ),
              child:  Form(
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 25),
                    builduserdetail(addUserController.usernamecontroller.value,addUserController.agecontroller.value),
                    const SizedBox(height: 12),
                    buildemailwiget(addUserController.emailcontroller.value),
                    const SizedBox(height: 12),
                    builddateofbirth(context, addUserController),
                    const SizedBox(height: 12),
                    builduserother(addUserController),
                    SizedBox(height: 12,),
                    buildphonetext(addUserController, context),
                    const SizedBox(height: 12),
                    buildaddresswidgtet(addUserController.addresscontroller.value),
                    const SizedBox(height: 12),
                    buildbiowidgtet(addUserController.userbiocontroller.value),
                    SizedBox(height: 12,),

                    const SizedBox(height: 30),
                    buildsavebutton(addUserController,formkey,imageController).animate()
                        .fade(duration: 900.ms)
                        .scale(delay: 1200.ms),
                    const SizedBox(height: 20),
                  ],
                ).animate()
                    .fade(duration: 700.ms)
                    .scale(delay: 1000.ms),
              )),
        )
      ],),),
  );

}