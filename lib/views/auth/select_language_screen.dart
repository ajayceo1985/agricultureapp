import 'package:lazygarden/controllers/select_language_controller.dart';

import '../../generated/assets.dart';
import '../../routes/routes_page.dart';
import '../../utils/all_imports.dart';

class SelectLanguageScreen extends StatelessWidget {
  SelectLanguageScreen({super.key});
  final controller = Get.put(SelectLanguageController()); //
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              Assets.iconsSplashLogo,
              height: 49,
              width: Get.width - 27,
            ),
            SizedBox(height: Get.height * 0.15),
            AppText(
              text: AppString.selectLanguage,
              textSize: AppTextSize.textSize18,
              fontWeight: AppTextWeight.semiBoldText,
            ),
            SizedBox(height: 60),
            Obx(() {
              return languageSelection(
                onTap: () {
                  controller.selectedLang.value = "eng";
                  controller.selectedIndex.value = 0;
                  Get.updateLocale(const Locale('en', 'US'));
                  controller.update();
                  controller.dbHelper.saveLanguage("eng");
                  Get.offAllNamed(AppRoutes.onboardingView);
                },
                title: AppString.english,
                image: Assets.iconsEnglish,
                isSelected: controller.selectedIndex.value == 0,
              );
            }),
            SizedBox(height: 20),
            Obx(() {
              return languageSelection(
                onTap: () {
                  controller.selectedLang.value = "portug";
                  controller.selectedIndex.value = 1;
                  Get.updateLocale(const Locale('de', 'DE'));
                  controller.update();
                  controller.dbHelper.saveLanguage("portug");
                  Get.offAllNamed(AppRoutes.onboardingView);
                },
                title: AppString.german,
                image: Assets.iconsGerman,
                isSelected: controller.selectedIndex.value == 1,
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget languageSelection({
    required VoidCallback onTap,
    required String title,
    required String image,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 102,
        width: 153,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xffDFF5D9) : Color(0xffE9E9E9),
          border: Border.all(
            width: 0.8,
            color: isSelected ? AppColor.themeColor : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 30,
              width: 30,
              color: isSelected ? AppColor.themeColor : AppColor.greyColor,
            ),
            AppText(
              text: title,
              textSize: AppTextSize.textSize14,
              fontWeight: AppTextWeight.semiBoldText,
            ),
          ],
        ),
      ),
    );
  }
}
