import 'package:lazygarden/controllers/home/settings_controller.dart';
import 'package:lazygarden/utils/all_imports.dart';

class ContactUsScreen extends StatelessWidget {
  ContactUsScreen({super.key});
  final controller = Get.put(SettingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true, title: AppString.contactUs),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          spacing: 20,
          children: [
            AppTextField(
              controller: controller.nameController,
              title: AppString.name,
              hintText: AppString.enterName,
            ),
            AppTextField(
              controller: controller.emailController,
              title: AppString.email,
              hintText: AppString.enterEmail,
              keyboardType: TextInputType.emailAddress,
              inputFormatters: [
                FilteringTextInputFormatter.deny(
                  RegExp(Utils().regexToRemoveEmoji),
                ),
              ],
            ),
            AppTextField(
              controller: controller.messageController,
              maxLines: 5,
              title: AppString.message,
              hintText: AppString.enterMessage,
            ),
            SizedBox(height: 20),
            AppButton(text: AppString.submit, onTap: () {
              controller.contactUs();
            }),
          ],
        ),
      ),
    );
  }
}
