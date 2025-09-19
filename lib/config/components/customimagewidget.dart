

import 'dart:io';

import 'package:ads/getx/imagecontrollers.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../domains/appcolors.dart';

class CustomImageWidget extends StatelessWidget {
  final String image;
  const CustomImageWidget({super.key,this.image = ""});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 70,
          backgroundColor: Colors.black12,
          backgroundImage: image != null && image.isNotEmpty?FileImage(File(image)):null,
          child: image == null || image.isEmpty?
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt),
                Text("Upload image",style: TextStyle(fontFamily: "body_p",fontSize: 17),)
              ],
            ),
          ):null,
        ),
        Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.scaffoldlightmode
                  : AppColors.scaffolddarkmode,
              child: Icon(Icons.camera_alt,color:  Theme.of(context).brightness == Brightness.dark
                  ? AppColors.scaffolddarkmode
                  : AppColors.scaffoldlightmode,),
            ))
      ],
    );
  }
}


Future<void>imagepickerwidget(BuildContext context){
  final ImageController imageController = Get.put(ImageController());
  return showDialog(context: context, builder: (context){
    return AlertDialog(
      content: SingleChildScrollView(
        child: Column(
          children: [
            customlisttile(context, (){
              Navigator.pop(context);
              imageController.getgalleryimage();
            }, "Gallery", Icon(Icons.library_add)),
            customlisttile(context, (){
              Navigator.pop(context);
              imageController.getcameraimage();
            }, "Camera", Icon(Icons.camera)),
            customlisttile(context, (){
              Navigator.pop(context);
              imageController.deleteimage();
            }, "Delete", Icon(Icons.delete,color: Colors.red,)),
          ],
        ),
      ),
    );
  });
}

Widget customlisttile(BuildContext context,VoidCallback callback,String title,Icon icon){
  return ListTile(
    title: Text(title,style: TextStyle(fontFamily: "body_c",fontSize: 14),),
    leading: icon,
    onTap: callback,
  );
}