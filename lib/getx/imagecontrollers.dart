

import 'package:ads/repositor/imaegerepositor.dart';
import 'package:get/get.dart';

class ImageController extends GetxController{
RxString imagepath= "".obs;

ImageRepository imageRepository = ImageRepository();

getcameraimage()async{
  final image = await imageRepository.cameraimage();
  if(image != null && image.path.isNotEmpty){
    imagepath.value = image.path.toString();
  }
}

getgalleryimage()async{
  final image = await imageRepository.galleryimage();
  if(image != null && image.path.isNotEmpty){
    imagepath.value = image.path.toString();
  }
}

deleteimage()async{
  imagepath.value = "";
}

}