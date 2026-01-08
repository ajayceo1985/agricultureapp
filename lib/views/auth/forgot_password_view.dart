import 'package:lazygarden/controllers/sign_up_controller.dart';
import 'package:lazygarden/utils/all_imports.dart';

class ForgotPasswordView extends StatelessWidget {
  ForgotPasswordView({super.key});
  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [
            AppText(
              text: AppString.forgotPassword,
              textSize: AppTextSize.textSize35,
              fontWeight: AppTextWeight.semiBoldText,
            ),
            SizedBox(height: Get.height * 0.05),
            AppText(
              text: AppString.kindlyProvide,
              textSize: AppTextSize.textSize15,
              fontWeight: AppTextWeight.semiBoldText,
            ),
            SizedBox(height: Get.height * 0.01),
            AppTextField(
              controller: controller.forgotEmailController,
              title: AppString.email,
              hintText: AppString.enterEmail,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: Get.height * 0.08),
            AppButton(
              text: AppString.send,
              onTap: () {
                controller.forgetPassword();
                // Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
