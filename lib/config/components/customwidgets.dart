

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../allpaths.dart';

Widget buildtitle(){
  return  Text(
    "Add New User",
    style: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
      fontFamily: "heading",
    ),
  );
}
Widget builddateofbirth(BuildContext context,AddUserController addUserController){
  return  Obx(()=>CustomTextfield(
    label: "Date of birth",
    prefficicon: Icon(Icons.date_range_outlined,size: 12,),
    onTap: ()async{
      DateTime ?datetime  = await showDatePicker(context: context,
          firstDate: DateTime(1980),
          lastDate: DateTime.now());
      if(datetime != null){
        addUserController.change_date_ofbirth("${datetime.day}-${datetime.month}-${datetime.year}");
      }
    },
    hint: addUserController.dateofbirth.value,textInputType: TextInputType.number,),);
}
Widget builduserdetail(TextEditingController usernamecontroller,agecontrller){
  return Row(
    children: [
      Expanded(child: CustomTextfield(
        label: "Username",
        hint: "Enter username",
        validator: (value)=>AppVallidations.usernamevalidation(value.toString()),
        controller: usernamecontroller,
        prefficicon: Icon(Icons.account_circle,size: 12,),
      ),),
      SizedBox(width: 5,),
      Expanded(child: CustomTextfield(
        label: "Age",
        hint: "Enter Age",
        textInputType: TextInputType.number,
        // validator: (value)=>AppVallidations.usernamevalidation(value.toString()),
        controller: agecontrller,
        prefficicon: Icon(Icons.person,size: 12,),
      ),)
    ],
  );
}
Widget buildemailwiget(TextEditingController emailcontroller){
  return CustomTextfield(
    label: "Email", hint: "Enter email",
    validator: (value)=>AppVallidations.emailvalidation(value.toString()),
    controller: emailcontroller,
    prefficicon: Icon(Icons.email,size: 12,),
  );
}
Widget buildbiowidgtet(TextEditingController biocontroller){
  return CustomTextfield(
    label: "Bio", hint: "Tell something...",line: 3,
    validator: (value)=>AppVallidations.userbiovallidarion(value.toString()),
    controller: biocontroller,
    prefficicon: Icon(Icons.biotech,size: 12,),
  );
}
Widget buildaddresswidgtet(TextEditingController addresscontroller){
  return CustomTextfield(
    label: "Address", hint: "Enter address", line: 3,
    validator: (value)=>AppVallidations.userbiovallidarion(value.toString()),
    controller: addresscontroller,
    prefficicon: Icon(Icons.location_on,size: 12,),
  );
}
Widget buildphonetext(AddUserController addUserController,BuildContext context){
  return Obx(()=>PhoneTextField(
      controller: addUserController.phonecontroller.value,
      countrycode: addUserController.countrycode.value,
      callback:(){
        showCountryPicker(
            context: context,
            onSelect: (value){
              print(value.countryCode);
              print(value.flagEmoji);
              addUserController.change_countrycode("${value.flagEmoji} +${value.phoneCode}");
            });
      }),);
}
Widget buildimagewidget(AddUserController addUserController,ImageController imageController,BuildContext context,String?image){
  return  Obx(() {
    if(imageController.imagepath.value.isNotEmpty){
      addUserController.addimages(imageController.imagepath.value);
      print("Image Added ${addUserController.image}");
    }
    return InkWell(
      onTap: () => imagepickerwidget(context),
      child: imageController.imagepath.isNotEmpty
          ? CustomImageWidget(image: imageController.imagepath.value)
          : CustomImageWidget(image:image??""),
    );
  });
}
Widget buildsavebutton(AddUserController addUserController,GlobalKey<FormState> formkey,ImageController imageController){
  return  SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      child:  Obx((){
        switch(addUserController.userenum.value){
          case AddUserEnum.loading:
            return CupertinoActivityIndicator(color: Colors.white,);
          case AddUserEnum.failure:
          case AddUserEnum.success:
          case AddUserEnum.initial:
            return  Text(
              "Save User",
              style: TextStyle(fontSize: 18, fontFamily: "heading",color: Colors.white),
            );
        }
      }),
      onPressed: () {
        if(formkey.currentState!.validate()){
          print("Talha Afiir");
          if(imageController.imagepath.isEmpty){
            Get.snackbar("Warning", "Add user image please");
          }else{
            addUserController.adduserindatabase();
            imageController.deleteimage();

          }
        }

      },
    ),
  );
}
Widget buildaddusersheet(Widget child){
  return DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.9,
    minChildSize: 0.6,
    maxChildSize: 0.95,
    builder: (context, scrollController) {
      return Container(
          padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 16),
          child: SingleChildScrollView(
              controller: scrollController,
              child: child
          ));
    },
  );
}
Widget adswidget(AdsControllers adsControllers){
  return  Obx(()=>adsControllers.isnavbannerloaded.value
      ?Container(
      height: adsControllers.navad.size.height.toDouble(),
      child: AdWidget(ad: adsControllers.navad))
      :Container());
}
Widget builduserother(AddUserController addUserController){
  return Row(
    children: [
      Expanded(child:  GenderDropdown(addUserController: addUserController),),
      SizedBox(width: 5,),
      Expanded(child:CategoryDropdown(addUserController: addUserController), )
    ],
  );
}
Widget buildchngethemebutton(BuildContext context){
  return IconButton(onPressed: (){Theme.of(context).brightness == Brightness.light?
  Get.changeTheme(AppThemes.darkthemedata):
  Get.changeTheme(AppThemes.lightthemedata);},
      icon: Icon(Theme.of(context).brightness == Brightness.dark?Icons.light_mode:Icons.dark_mode));
}
Widget builddeletebutton(AddUserController addUserController){
  return Obx(()=>Visibility(
      visible: addUserController.visible.value,
      child: IconButton(onPressed: (){
        print(addUserController.deletedlist);
        addUserController.deletealluser();
        addUserController.hidevisible();
      }, icon: Icon(Icons.delete,color: Colors.redAccent,))),);
}
Widget buildmultiplescreen(AddUserController addUserController){
  return   Obx((){
    switch(addUserController.selectedbutton.value){
      case ButtonEnum.All:
        return AllUserData(addUserController: addUserController,userdata: addUserController.searcheduserlist.value,listname: "User",);
      case ButtonEnum.Student:
        return AllUserData(addUserController: addUserController,userdata: addUserController.studentlist.value,listname: "student",);
      case ButtonEnum.Worker:
        return AllUserData(addUserController: addUserController,userdata: addUserController.workerlist.value,listname: "Worker",);
      case ButtonEnum.Teacher:
        return AllUserData(addUserController: addUserController,userdata: addUserController.teacherlist.value,listname: "Teacher",);
      case ButtonEnum.Doctor:
        return AllUserData(addUserController: addUserController,userdata: addUserController.doctorlist.value,listname: "Doctor",);
      case ButtonEnum.Engineer:
        return AllUserData(addUserController: addUserController,userdata: addUserController.engineerlist.value,listname: "Engineer",);
      case ButtonEnum.Other:
        return AllUserData(addUserController: addUserController,userdata: addUserController.otherlist.value,listname: "Other",);
    }
  });
}
Widget buildelevatedbutton(BuildContext context,AddUserController addUserController,int index){
  return Obx(()=>ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: addUserController.selectedindex.value == index
              ? AppColors.buttonlightmode
              :Theme.of(context).brightness == Brightness.dark
              ? Colors.white10
              : AppColors.scaffoldlightmode ,

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))
      ),
      onPressed: (){
        addUserController.change_color(index);
        addUserController.selectnextbutton(addUserController.enumlist[index]);
      },
      child: Text(addUserController.buttonlist[index],style: TextStyle(fontSize: 13,fontFamily: "title",color:
      addUserController.selectedindex.value == index
          ? Colors.white:
      Theme.of(context).brightness == Brightness.dark
          ? AppColors.scaffoldlightmode
          : AppColors.scaffolddarkmode, ),)),);
}
Widget buildfloatingaction(BuildContext context,AdsControllers controller){
  return FloatingActionButton(
    backgroundColor: AppColors.buttonlightmode,
    onPressed: (){
      if(controller.isbackadloaded.value){
        controller.backadd?.show();
      }else{
        controller.inirializebackadd();
      }
      addUserDataDialog(context);
    },
    child: Icon(Icons.add,color: Colors.white,),);
}