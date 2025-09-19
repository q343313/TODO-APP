import 'package:ads/data/notificationdata/notificationservices.dart';
import 'package:get/get.dart';
import '../../allpaths.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});
  @override
  State<StatefulWidget> createState()=>_SplashScreens();
}
class _SplashScreens extends State<SplashScreen>{
  final NotificationServices notificationServices = NotificationServices();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    background();
    notificationServices.init();
    notificationServices.getpermission();
    notificationServices.firebaseinit();
    notificationServices.getservertoken().then((value)=>print((value)));

    SpalshServices.changescreen(context);
  }

  background()async{
    await notificationServices.backgroundmessage();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image: AssetImage("assets/image/todo.png"),width: 160,height: 160,).animate()
                .fade(duration: 500.ms)
                .scale(delay: 800.ms)
          ],
        ),
      ),
      floatingActionButton: AutoSizeText(
        "Todo App",minFontSize:26 ,
        maxFontSize:36,
        style: TextStyle(
            fontFamily: "heading",fontSize: Get.width * 0.025),).animate()
        .fadeIn()
        .scale()
        .move(delay: 600.ms, duration: 1100.ms),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

}