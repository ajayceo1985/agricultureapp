import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/db_helper.dart';

import '../routes/routes_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    Future.delayed(const Duration(seconds: 3), () {
      if (DbHelper().getIsLoggedIn() == true) {
        Get.offAllNamed(AppRoutes.dashBoardView);
        return;
      }
      Get.offAllNamed(AppRoutes.selectLanguage);
    });
    getLanguageData();
    super.initState();
  }

  getLanguageData() async {
    if (DbHelper().getLanguage() != "" && DbHelper().getLanguage() != null) {
      Locale locale =
          DbHelper().getLanguage() == "eng"
              ? const Locale('en', 'US')
              : const Locale('de', 'DE');
      if (locale != Get.locale) {
        Get.updateLocale(locale);
      }
    } else {
      DbHelper().saveLanguage("portug");
      //DbHelper().saveLanguage("eng");
      print("home page -------------");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: context.height,
        width: context.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesSplash),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Image.asset(
            Assets.iconsSplashLogo,
            height: 49,
            width: Get.width - 27,
          ),
        ),
      ),
    );
  }
}
