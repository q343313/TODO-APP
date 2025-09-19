
import 'package:ads/allpaths.dart';
import 'package:get/get.dart';

class AddUserController extends GetxController{
  final UserDataBase userDataBase;
  AddUserController(this.userDataBase);

  RxList alluserlist = [].obs;
  RxList<String> categories = ["Student", "Worker", "Teacher", "Doctor", "Engineer", "Other",].obs;
  RxList<String>genders = ["Male","Female","Other"].obs;
  RxString image = "".obs;
  RxString countrycode = "🇵🇰 +92".obs;
  RxString dateofbirth = "Date of Birth".obs;
  Rx<AddUserEnum> userenum = AddUserEnum.initial.obs;
  RxBool loading = false.obs;
  RxBool visible  =false.obs;
  String?selectedgender;
  String?selectedvalue;

  final emailcontroller = TextEditingController().obs;
  final usernamecontroller = TextEditingController().obs;
  final addresscontroller = TextEditingController().obs;
  final userbiocontroller= TextEditingController().obs;
  final phonecontroller = TextEditingController().obs;
  final agecontroller = TextEditingController().obs;
  final searchcontroller  =TextEditingController().obs;

  final  deletedlist = <int>[].obs;
  RxList doctorlist = [].obs;
  RxList studentlist = [].obs;
  RxList workerlist = [].obs;
  RxList otherlist = [].obs;
  RxList teacherlist = [].obs;
  RxList engineerlist = [].obs;
  RxList searcheduserlist = [].obs;

  RxList<String> buttonlist = ["All","Student", "Worker", "Teacher", "Doctor", "Engineer", "Other",].obs;
  final  selectedbutton = ButtonEnum.All.obs;
  RxList<ButtonEnum> enumlist = [ButtonEnum.All,ButtonEnum.Student,ButtonEnum.Worker,ButtonEnum.Teacher,ButtonEnum.Doctor,ButtonEnum.Engineer,ButtonEnum.Other,].obs;
  RxInt selectedindex = 0.obs;



void change_dropdown(String value)=>selectedvalue = value;
void change_countrycode(String newcode)=>countrycode.value  =newcode;
void change_gender(String value)=>selectedgender = value;
void change_date_ofbirth(String dateof)=>dateofbirth.value = dateof;
void addimages(String images)=>image.value = images;
void change_enum(AddUserEnum addenum)=>userenum.value = addenum;
void showvisible(){
  visible.value = true;
  deletedlist.value.clear();
}
void hidevisible (){
  visible.value = false;
  deletedlist.value.clear();
}
void change_color(int index)=>selectedindex.value = index;
void selectnextbutton(ButtonEnum enumb)=>selectedbutton.value  = enumb;

void adduserindatabase()async{
  change_enum(AddUserEnum.loading);
  try {

    TodoModels todoModels = TodoModels(
        username: usernamecontroller.value.text,
        phone: phonecontroller.value.text,
        datetime: "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}",
        dof: dateofbirth.value,
        bio: userbiocontroller.value.text,
        contrycode: countrycode.value,
        gender: selectedgender??"Male",
        useraddress:addresscontroller.value.text,
        userage: int.parse(agecontroller.value.text),
        usercategry: selectedvalue??"Other",
        userimages: image.value,
        email: emailcontroller.value.text
    );
    await userDataBase.adduserindatabase(todoModels);
    alluserlist.value = await userDataBase.getuserdata();
    searcheduserlist.value = alluserlist;
    alldatalist();
    change_enum(AddUserEnum.success);
    Get.back();
    Get.snackbar("User Added", "User added in sqflite successfully");
    resetuserdata();
  }catch(e){
    change_enum(AddUserEnum.failure);
    Get.snackbar("User Add Failed", "User added Failed in sqflite database");
  }
}
void getuserdata()async{

  loading.value = true;
    alluserlist.value = await userDataBase.getuserdata();
    searcheduserlist.value  =alluserlist;
  alldatalist();
    loading.value = false;
}
void resetuserdata(){
  userbiocontroller.value.clear();
  usernamecontroller.value.clear();
  emailcontroller.value.clear();
  addresscontroller.value.clear();
  selectedvalue = null;
  selectedgender = null;
  dateofbirth.value = "Date of Birth";
  agecontroller.value.clear();
  phonecontroller.value.clear();
  countrycode.value = "🇵🇰 +92";
}
void deleteuser(int userid)async{
  await userDataBase.deleteuser(userid);
  alluserlist.value = await userDataBase.getuserdata();
  alldatalist();
}
void addvalueindeletedlist(int uerid){
  if(deletedlist.contains(uerid)){
    deletedlist.value = deletedlist.value.where((e)=>e != uerid).toList();
  }else{
    deletedlist.value = [...deletedlist.value,uerid];
  }
}
void deletealluser()async{
  print(deletedlist);
  List<int> newlit = [...deletedlist];
  await userDataBase.alldeleted(newlit);
  alluserlist.value = await userDataBase.getuserdata();
  searcheduserlist.value = alluserlist.value;
  alldatalist();
  searchcontroller.value.clear();
  newlit.clear();
}
void updateuserdata(TodoModels todomodels)async{
  final username = usernamecontroller.value.text.isEmpty?todomodels.username:usernamecontroller.value.text;
  final email = emailcontroller.value.text.isEmpty?todomodels.email:emailcontroller.value.text;
  final phone = phonecontroller.value.text.isEmpty?todomodels.phone:phonecontroller.value.text;
  final address = addresscontroller.value.text.isEmpty?todomodels.useraddress:addresscontroller.value.text;
  final bio = userbiocontroller.value.text.isEmpty?todomodels.bio:userbiocontroller.value.text;
  TodoModels todoModels = TodoModels(
    userid: todomodels.userid,
      username: username,
      phone:phone,
      datetime: todomodels.datetime,
      dof: todomodels.dof,
      bio:bio,
      contrycode: countrycode.value,
      gender: selectedgender??todomodels.gender,
      useraddress:address,
      userage: todomodels.userage,
      usercategry: selectedvalue??todomodels.usercategry,
      userimages: image.value.isEmpty?todomodels.userimages:image.value,
      email:email
  );

  await userDataBase.updateduser(todoModels);
  alluserlist.value =await userDataBase.getuserdata();
  searcheduserlist.value = alluserlist.value;
  alldatalist();
  Get.back();
  resetuserdata();
}
void searchuser(String query)async{
    if (query.isEmpty) {
      alluserlist.value = await userDataBase.getuserdata();
      searcheduserlist.value  = alluserlist.value;
      alldatalist();
      searchcontroller.value.clear();
      searchcontroller.value.text = "";
      return;
    }

    var lowerQuery = query.toLowerCase();
    searcheduserlist.value = alluserlist.where((user) {
      return user.username.toLowerCase().contains(lowerQuery) ||
          user.email.toLowerCase().contains(lowerQuery);
    }).toList();

 alldatalist();
  }
void  alldatalist(){
  doctorlist.value = searcheduserlist.value.where((e)=>e.usercategry == "Doctor").toList();
  teacherlist.value = searcheduserlist.value.where((e)=>e.usercategry == "Teacher").toList();
  otherlist.value  = searcheduserlist.value.where((e)=>e.usercategry == "Other").toList();
  workerlist.value = searcheduserlist.value.where((e)=>e.usercategry == "Worker").toList();
  engineerlist.value = searcheduserlist.value.where((e)=>e.usercategry == "Engineer").toList();
  studentlist.value =searcheduserlist.value.where((e)=>e.usercategry == "Student").toList();
}

}