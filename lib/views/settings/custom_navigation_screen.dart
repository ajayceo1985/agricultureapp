import 'package:lazygarden/controllers/home/fertilizer_controller.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:lazygarden/controllers/home/custom_navigation_controller.dart';
import 'package:lazygarden/controllers/dashboard_controller.dart'; // Import DashboardController
import 'package:lazygarden/utils/all_imports.dart'; // Ensure this contains AppString, Utils etc.

class CustomNavigationScreen extends StatelessWidget {
  CustomNavigationScreen({super.key});
  final controller = Get.put(CustomNavigationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true, title: AppString.customNavigation),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            AppText(
              text: AppString.selectYourFavourite,
              textSize: AppTextSize.textSize13,
              lineHeight: 1.4,
            ),
            SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.customNavigationList.length,
              itemBuilder: (context, index) {
                final data = controller.customNavigationList[index];
                if (index == 0) {
                  data.selectedIndex?.value = false;
                }
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 10,
                  ),
                  child: Obx(
                    () => Row(
                      children: [
                        CircleAvatar(
                          radius: 18.5,
                          backgroundColor:
                              index == 0
                                  ? AppColor.greyColor
                                  : controller.getCircleColor(index),
                          child: Image.asset(
                            data.image ?? "",
                            width: 15,
                            height: 15,
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: AppText(
                            text: data.title ?? "",
                            textSize: AppTextSize.textSize13,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (index == 0) {
                              return;
                            }
                            if (index > 4) {
                              return;
                            }
                            data.selectedIndex?.value =
                                !(data.selectedIndex?.value ?? false);
                          },
                          child: Icon(
                            data.selectedIndex!.value
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color:
                                index == 0
                                    ? AppColor.greyColor
                                    : index > 4
                                    ? AppColor.greyColor
                                    : AppColor.themeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 40),
            AppButton(
              text: AppString.update,
              onTap: () async {
                int trueCount =
                    controller.customNavigationList
                        .where((item) => item.selectedIndex?.value == true)
                        .length;

                if (Get.find<DashboardController>().tempItems.length == 5 &&
                    trueCount == 4) {
                  Utils.showErrorDialog(AppString.atMax);

                  return;
                }
                for (
                  int i = 0;
                  i < controller.customNavigationList.length;
                  i++
                ) {
                  if (i == 1) {
                    DbHelper().saveAILogin(
                      controller.customNavigationList[i].selectedIndex?.value ??
                          false,
                    );
                  } else if (i == 2) {
                    DbHelper().saveLinkTree(
                      controller.customNavigationList[i].selectedIndex?.value ??
                          false,
                    );
                  } else if (i == 3) {
                    DbHelper().saveFertilizer(
                      controller.customNavigationList[i].selectedIndex?.value ??
                          false,
                    );
                  } else if (i == 4) {
                    DbHelper().saveGardenWork(
                      controller.customNavigationList[i].selectedIndex?.value ??
                          false,
                    );
                  }
                }
                Utils.sucessSnackBar(AppString.navigationUpdatedSuccessfully);
                Get.find<DashboardController>().refreshNavigation();

                Get.offAllNamed(
                  AppRoutes.dashBoardView,
                ); // Navigate back to dashboard
              },
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
