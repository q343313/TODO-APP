
import 'package:ads/allpaths.dart';
import 'package:get/get.dart';

class Detailscreens extends StatelessWidget {
  final TodoModels todoModels;
  final AdsControllers adsControllers;
  const Detailscreens({super.key,required this.todoModels,required this.adsControllers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(todoModels.username,),
        leading: IconButton(onPressed: (){
          if(adsControllers.isbackadloaded.value){
            adsControllers.backadd?.show();
          }else{
            adsControllers.inirializebackadd();
          }
         Get.back();
        }, icon: Icon(Icons.arrow_back_sharp)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildshowimage(todoModels),
              SizedBox(height: 17,),
              reusablerow(
                buildaboutuser(context, "Date of Birth"),
                builddetailwidget(todoModels.dof,"body_c",15),
              ),
              SizedBox(height: 17,),
              reusablerow(
                buildaboutuser(context, "Gender"),
                builddetailwidget(todoModels.gender,"body_c",15),
              ),
              SizedBox(height: 17,),
              reusablerow(
                buildaboutuser(context, "Category"),
                builddetailwidget(todoModels.usercategry,"body_c",15),
              ),
              SizedBox(height: 17,),
              reusablerow(
                buildaboutuser(context, "PhoneNumber"),
                builddetailwidget(todoModels.contrycode + todoModels.phone,"body_c",15),
              ),
              SizedBox(height: 17,),
               buildaboutuser( context, "About ${todoModels.username}",),
             builddetailwidget(todoModels.bio,"body_p",20),
              SizedBox(height: 17,),
              buildaboutuser(context, "Address"),
              builddetailwidget(todoModels.useraddress,"body_p",20),

            ],
          ).animate()
            .fade(duration: 400.ms)
            .scale(delay: 700.ms),
        ),

    );
  }
}


Widget buildaboutuser(BuildContext context,String title){
  return AutoSizeText(
   title,
    maxFontSize: 24,
    minFontSize: 18,
    style: TextStyle(
        fontFamily: "title",fontSize: Get.width *0.025,color: Theme.of(context).brightness == Brightness.dark
        ? Colors.blue.shade400
        : Colors.blue),);
}
Widget buildshowimage(TodoModels todoModels){
  return ClipRRect(
    borderRadius: BorderRadius.circular(30),
    child: Image(image: FileImage(File(todoModels.userimages)),width: double.infinity,height: 250,),
  );
}
Widget builddetailwidget(String detail,String fontfamily,double size){
  return  AutoSizeText(
    detail,
    maxFontSize: 24,
    minFontSize:size,
    style: TextStyle(
        fontFamily: fontfamily,fontSize: Get.width *0.025),);
}
Widget reusablerow(Widget child1,Widget child2){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      child1,
      child2
    ],
  );
}