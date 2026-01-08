import 'package:lazygarden/controllers/home/home_controller.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../generated/assets.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key}) {
    controller.getNotificationList();
  }
  final controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true, title: AppString.notifications),
      body: Obx(
        () =>
            controller.notificationList.isEmpty
                ? controller.notificationLoad.value
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(Assets.iconsAiLogo, height: 101),
                          SizedBox(height: 16),
                          AppText(
                            text: AppString.noNotificationFound,
                            textAlign: TextAlign.center,
                            textSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    )
                    : SizedBox.shrink()
                : ListView.separated(
                  itemBuilder: (context, index) {
                    var data = controller.notificationList[index];
                    return Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Image.asset(Assets.iconsNotificationIcon, height: 34),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: AppText(
                                        text: data?.title ?? "",
                                        fontWeight: AppTextWeight.semiBoldText,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2),
                                AppText(
                                  text: data?.description ?? "",
                                  textSize: 10,
                                  lineHeight: 1.4,
                                  color: Color(0xff848484),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider();
                  },
                  itemCount: controller.notificationList.length,
                ),
      ),
    );
  }
}
