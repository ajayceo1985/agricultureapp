import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../utils/db_helper.dart';
import '../../utils/guest_login_widget.dart';

class AiBotScreen extends StatelessWidget {
  const AiBotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          DbHelper().getUserModel() == null
              ? AppGuestLoginWidget().paddingSymmetric(horizontal: 20)
              : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(Assets.iconsAiLogo, height: 101),
                    SizedBox(height: 16),
                    AppText(
                      text: AppString.welcomeAiGardenAssistant,
                      textAlign: TextAlign.center,
                      textSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 41),
                    AppButton(
                      width: Get.width - 200,
                      text: AppString.startChat,
                      onTap: () {
                        Get.toNamed(AppRoutes.chatScreen);
                      },
                    ),
                  ],
                ),
              ),
    );
  }
}
