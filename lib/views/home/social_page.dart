import 'package:lazygarden/controllers/home/settings_controller.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../utils/db_helper.dart';

class SocialPage extends StatelessWidget {
  SocialPage({super.key}) {
    if (DbHelper().getUserModel() != null) {
      controller.getSocialMedialLink();
    }
  }
  final controller = Get.put(SettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: false, title: "Social Connectivity"),
      body: SingleChildScrollView(
        child: Column(
          spacing: 50,
          children: [
            controller.socialMedialLink[0]?.youtubeLink == null
                ? SizedBox.shrink()
                : socialContainer(
                  onTap: () {
                    controller.launchURL(
                      controller.socialMedialLink[0]?.youtubeLink,
                    );
                  },
                  image: Assets.iconsYoutubeIcon,
                  text: "YouTube",
                  type: 0,
                ),
            controller.socialMedialLink[0]?.instagramLink == null
                ? SizedBox.shrink()
                : socialContainer(
                  onTap: () {
                    controller.launchURL(
                      controller.socialMedialLink[0]?.instagramLink,
                    );
                  },
                  image: Assets.iconsInstaIcon,
                  text: "Instagram",
                ),
            controller.socialMedialLink[0]?.facebookLink == null
                ? SizedBox.shrink()
                : socialContainer(
                  image: Assets.iconsFacebookIcon,
                  onTap: () {
                    controller.launchURL(
                      controller.socialMedialLink[0]?.facebookLink,
                    );
                  },
                  text: "Facebook",
                  type: 0,
                ),
            controller.socialMedialLink[0]?.twitterLink == null
                ? SizedBox.shrink()
                : socialContainer(
                  image: Assets.iconsTiktokIcon,
                  text: "Tik Tok",
                  onTap: () {
                    controller.launchURL(
                      controller.socialMedialLink[0]?.twitterLink,
                    );
                  },
                ),
          ],
        ),
      ),
    ).paddingSymmetric(horizontal: 15);
  }

  Widget socialContainer({
    String? image,
    String? text,
    int? type,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(color: Color(0xffF1FFEE)),
        child:
            type == 0
                ? Row(
                  children: [
                    Image.asset(image ?? '', height: 66, width: 66),
                    Spacer(),
                    AppText(
                      text: text ?? "",
                      textSize: 16,
                      fontWeight: AppTextWeight.semiBoldText,
                    ),
                  ],
                )
                : Row(
                  children: [
                    AppText(
                      text: text ?? "",
                      textSize: 16,
                      fontWeight: AppTextWeight.semiBoldText,
                    ),
                    Spacer(),
                    Image.asset(image ?? '', height: 66, width: 66),
                  ],
                ),
      ),
    );
  }
}
