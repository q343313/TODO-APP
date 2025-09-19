


import 'package:get/get.dart';

class NotificationController extends GetxController{
  RxInt totalmesage = 0.obs;

  addmessage(){
    totalmesage.value+=1;
  }
  removemessage(){
    totalmesage.value -=1;
  }

  deleteallmessage(){
    totalmesage.value = 0;
  }
}