


import 'package:ads/data/adsdata/getadsdata.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsControllers extends GetxController{
  RxBool isnavbannerloaded = false.obs;
  RxBool isappbannerloaded = false.obs;
  RxBool isbackadloaded = false.obs;

  late BannerAd navad;
  late BannerAd appadd;
   InterstitialAd? backadd;

  void initializenavad()async{
    navad = BannerAd(
        size: AdSize.banner,
        adUnitId:  "ca-app-pub-3940256099942544/6300978111"
        , listener: AdManagerBannerAdListener(
      onAdFailedToLoad: (ad,error){
        print("Errror ${error}");
        isnavbannerloaded.value = false;
      },
      onAdClosed: (ad){
        ad.dispose();
        isnavbannerloaded.value = false;
      },
      onAdLoaded: (ad){
        isnavbannerloaded.value = true;
        print("Nav Add loaded");
      }
    ),
        request: AdRequest());

    await navad.load();
  }

  void initializeappad()async{
    appadd = BannerAd(
        size: AdSize.banner,
        adUnitId: "ca-app-pub-3940256099942544/6300978111"
        , listener: AdManagerBannerAdListener(
        onAdFailedToLoad: (ad,error){
          print("Errror ${error}");
          isappbannerloaded.value = false;
        },
        onAdClosed: (ad){
          ad.dispose();
          isappbannerloaded.value = false;
        },
        onAdLoaded: (ad){
          isappbannerloaded.value = true;
          print("Nav Add loaded");
        }
    ),
        request: AdRequest());

    await appadd.load();
  }

  void inirializebackadd()async{
   await InterstitialAd.load(adUnitId:"ca-app-pub-3940256099942544/1033173712",
        request: AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
            onAdLoaded: (ads){
              print("Back  Add loaded");
              backadd  =ads;
              isbackadloaded.value = true;
              backadd?.fullScreenContentCallback = FullScreenContentCallback(
                  onAdDismissedFullScreenContent: (ad) {
                ad.dispose();
                isbackadloaded.value = false;
                inirializebackadd(); // yahan dubara ad load karega
              });
            },

    // Jab ad close ho to dobara load kar
            onAdFailedToLoad: (erorr){
              isbackadloaded .value =false;
            }
        ));
  }

}