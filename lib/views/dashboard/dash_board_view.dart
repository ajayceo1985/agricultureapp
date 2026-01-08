import 'package:firebase_auth/firebase_auth.dart';
import 'package:lazygarden/controllers/dashboard_controller.dart';
import 'package:lazygarden/data/network/api_constants.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/common_dialog.dart'; // Ensure this path is correct
import 'package:lazygarden/utils/all_imports.dart'; // Ensure this contains AppString, AppColor etc.
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:lazygarden/utils/image_view.dart';

import '../../utils/all_enums.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) {
          return;
        }
        DialogHelper.deleteAlertDialog(
          title: AppString.exit,
          message: AppString.areYouSureExit,
          action: () {
            Get.back();
            SystemNavigator.pop();
          },
        );
      },
      child: Scaffold(
        key: controller.scaffoldKey,
        endDrawer: Drawer(
          width: MediaQuery.of(context).size.width * 0.78,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ImageView.circle(
                        image:
                            "${ApiConstants.imageUrl}${DbHelper().getUserModel()?.image}",
                        height: 50,
                        fit: BoxFit.cover,
                        width: 50,
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: DbHelper().getUserModel()?.email ?? "",
                            textSize: 14,
                            color: Colors.grey.shade600,
                          ),
                          SizedBox(height: 3),
                          AppText(
                            text: DbHelper().getUserModel()?.name ?? "",
                            textSize: 17,
                            fontWeight: FontWeight.w600,
                            color: AppColor.blackColor,
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Divider(),
                  SizedBox(height: 30),
                  Column(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      AppText(text: "Premium", fontWeight: FontWeight.bold),
                      SizedBox(height: 30),
                      GestureDetector(
                        onTap: (){
                          Get.back();
                          Get.toNamed(AppRoutes.chatScreen);
                        },
                        child: AppText(
                          text: "Garden Expert",
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      AppText(
                        text: "Sand Calculator (Coming Soon)",
                        fontWeight: FontWeight.bold,
                      ),
                      AppText(
                        text: "Photo Recognition (Coming Soon)",
                        fontWeight: FontWeight.bold,
                      ),
                      AppText(
                        text: "Garden Bed planner (Coming Soon)",
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),

                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      Get.toNamed(AppRoutes.signUpView, arguments: ProfileType.fromProfile);
                    },
                    child: Row(
                      children: [
                        Image.asset(
                          Assets.iconsProfileDrawerIcon,
                          height: 30,
                          width: 30,
                        ),
                        SizedBox(width: 10),
                        AppText(
                          text: "Profile",
                          textSize: 14,
                          color: AppColor.blackColor.withOpacity(0.4),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15),
                  Divider(),
                  AppText(
                    text: "Settings",
                    textSize: 13,
                    color: Colors.grey.shade500,
                  ),

                  SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                      controller.showSettingSheet(context);
                    },
                    child: Row(
                      children: [
                        Image.asset(
                          Assets.iconsProfileSettingIcon,
                          height: 22,
                          width: 22,
                        ),
                        SizedBox(width: 12),
                        AppText(
                          text: "Settings",
                          textSize: 14,
                          color: AppColor.blackColor.withOpacity(0.4),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // ---- LOGOUT ----
                  GestureDetector(
                    onTap: () {
                      DialogHelper.logoutDialog(
                        title: AppString.logOut,
                        message: AppString.areYouSure,
                        action: () async {
                          await FirebaseAuth.instance.signOut();
                          Get.back();
                          controller.signOutApi();
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Icon(Icons.logout, size: 22, color: Colors.red),
                        SizedBox(width: 10),
                        AppText(
                          text: "Logout",
                          textSize: 14,
                          color: AppColor.redColor,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
        body: Obx(() => controller.getScreen()),
        bottomNavigationBar: Obx(
          () => SafeArea(
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColor.themeColor,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(
                      0.1,
                    ), // Use withOpacity for clarity
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: BottomNavigationBar(
                  selectedLabelStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    wordSpacing: 1,
                    height: 1.5,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    height: 1.6,
                    wordSpacing: 1,
                  ),
                  selectedFontSize: 10,
                  showSelectedLabels: true,

                  showUnselectedLabels: false,
                  unselectedFontSize: 10,
                  selectedItemColor: AppColor.whiteColor,
                  unselectedItemColor: AppColor.whiteColor.withOpacity(
                    0.5,
                  ), // Use withOpacity
                  backgroundColor: AppColor.themeColor,
                  type: BottomNavigationBarType.fixed,
                  currentIndex: controller.selectedIndex.value,
                  onTap: controller.updateIndex,
                  items:
                      controller
                          .getBottomNavigationBarItems(), // Get items from controller
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
