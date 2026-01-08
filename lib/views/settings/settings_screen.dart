import 'package:flutter/cupertino.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:lazygarden/utils/guest_login_widget.dart';

import '../../controllers/home/settings_controller.dart';
import '../../utils/all_imports.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key}) {
    if (DbHelper().getUserModel() != null) {
      controller.getSocialMedialLink();
    }
    controller.isCheck.value = DbHelper().getUserModel()?.newsLatter == 1;
    controller.isNotification.value =
        DbHelper().getUserModel()?.notificationStatus.toString() == "1";
  }
  final controller = Get.put(SettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          DbHelper().getUserModel() == null
              ? commonAppBar(isLeading: false)
              : commonAppBar(isLeading: false, title: AppString.setting),
      body:
          DbHelper().getUserModel() == null
              ? AppGuestLoginWidget().paddingSymmetric(horizontal: 20)
              : SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.settingList.length,
                      itemBuilder: (context, index) {
                        final data = controller.settingList[index];
                        return GestureDetector(
                          onTap: () {
                            controller.onTapFunctionality(index);
                          },
                          child: Container(
                            color: Colors.transparent,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 18.5,
                                      backgroundColor: controller
                                          .getCircleColor(index),
                                      child: Image.asset(
                                        data.image ?? "",
                                        width: index == 12 ? 30 : 15,
                                        height: index == 12 ? 30 : 15,
                                        color: AppColor.whiteColor,
                                      ),
                                    ),
                                    SizedBox(width: Get.width * 0.05),
                                    AppText(
                                      text: data.title ?? "",
                                      textSize: AppTextSize.textSize13,
                                    ),
                                    Spacer(),
                                    index == 1
                                        ? Obx(
                                          () => SizedBox(
                                            height: 20,
                                            width: 40,
                                            child: Transform.scale(
                                              scale: 0.5,
                                              child: CupertinoSwitch(
                                                thumbColor: AppColor.whiteColor,
                                                inactiveTrackColor: AppColor
                                                    .blackColor
                                                    .withValues(alpha: 0.70),
                                                activeTrackColor:
                                                    AppColor.themeColor,
                                                value:
                                                    controller
                                                        .isNotification
                                                        .value,
                                                onChanged: (value) {
                                                  controller
                                                      .isNotification
                                                      .value = !controller
                                                          .isNotification
                                                          .value;
                                                  controller
                                                      .notificationStatus();
                                                },
                                              ),
                                            ),
                                          ),
                                        )
                                        : Icon(
                                          Icons.arrow_forward_ios,
                                          size: 17,
                                        ),
                                  ],
                                ).paddingSymmetric(horizontal: 25, vertical: 5),
                                Divider(
                                  color: AppColor.blackColor,
                                  thickness: 0.5,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 21),
                    AppText(
                      text: AppString.socialMedia,
                      textSize: 13,
                      color: AppColor.blackColor.withValues(alpha: 0.4),
                    ),
                    SizedBox(height: 7),
                    Obx(
                      () =>
                          controller.socialMedialLink.isEmpty
                              ? SizedBox.shrink()
                              : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  controller
                                              .socialMedialLink[0]
                                              ?.instagramLink ==
                                          null
                                      ? SizedBox.shrink()
                                      : GestureDetector(
                                        onTap: () {
                                          controller.launchURL(
                                            controller
                                                .socialMedialLink[0]
                                                ?.instagramLink,
                                          );
                                        },
                                        child: CircleAvatar(
                                          radius: 18.5,
                                          backgroundColor: AppColor.themeColor,
                                          child: Image.asset(
                                            Assets.iconsInstagram,
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                      ),
                                  controller
                                              .socialMedialLink[0]
                                              ?.facebookLink ==
                                          null
                                      ? SizedBox.shrink()
                                      : GestureDetector(
                                        onTap: () {
                                          controller.launchURL(
                                            controller
                                                .socialMedialLink[0]
                                                ?.facebookLink,
                                          );
                                        },
                                        child: CircleAvatar(
                                          radius: 18.5,
                                          backgroundColor: AppColor.themeColor,
                                          child: Image.asset(
                                            Assets.iconsFbWhite,
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                      ),
                                  controller.socialMedialLink[0]?.twitterLink ==
                                          null
                                      ? SizedBox.shrink()
                                      : GestureDetector(
                                        onTap: () {
                                          controller.launchURL(
                                            controller
                                                .socialMedialLink[0]
                                                ?.twitterLink,
                                          );
                                        },
                                        child: CircleAvatar(
                                          radius: 18.5,
                                          backgroundColor: AppColor.themeColor,
                                          child: Icon(
                                            Icons.tiktok,
                                            color: AppColor.whiteColor,
                                          ),
                                        ),
                                      ),
                                  controller.socialMedialLink[0]?.youtubeLink ==
                                          null
                                      ? SizedBox.shrink()
                                      : GestureDetector(
                                        onTap: () {
                                          controller.launchURL(
                                            controller
                                                .socialMedialLink[0]
                                                ?.youtubeLink,
                                          );
                                        },
                                        child: CircleAvatar(
                                          radius: 18.5,
                                          backgroundColor: AppColor.themeColor,
                                          child: Image.asset(
                                            Assets.iconsYoutube,
                                            width: 15,
                                            height: 15,
                                          ),
                                        ),
                                      ),
                                ],
                              ),
                    ),
                  ],
                ),
              ),
    );
  }
}
