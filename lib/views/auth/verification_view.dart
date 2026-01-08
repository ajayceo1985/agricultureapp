import 'package:lazygarden/controllers/sign_up_controller.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/timer_class.dart';

class VerificationView extends GetView<SignUpController> {
  const VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    String email = Get.arguments as String;
    return Scaffold(
      appBar: commonAppBar(isLeading: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: Get.height * 0.02),
            AppText(
              text: AppString.verificationCode,
              textSize: AppTextSize.textSize35,
              fontWeight: AppTextWeight.semiBoldText,
            ),
            SizedBox(height: 35),
            AppText(
              text: AppString.sentVerificationCode,
              textSize: AppTextSize.textSize14,
              color: Colors.black.withValues(alpha: 0.8),
              textAlign: TextAlign.start,
              lineHeight: 1.4,
            ),
            AppText(
              text: email,
              textSize: AppTextSize.textSize14,
              fontWeight: AppTextWeight.mediumText,
              color: AppColor.themeColor,
              lineHeight: 1.4,
            ),
            SizedBox(height: 30),
            AppText(
              text: AppString.verification,
              textSize: 16,
              fontWeight: AppTextWeight.mediumText,
            ),
            SizedBox(height: 15),
            Pinput(
              keyboardType: TextInputType.number,
              controller: controller.otpController,
              length: 4,
              preFilledWidget: AppText(text: '-'),
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              defaultPinTheme: defaultPinTheme,
            ),
            SizedBox(height: 35),
            AppButton(
              text: AppString.verify,
              onTap: () {
                controller.submitOtp(email);
              },
            ),
            SizedBox(height: Get.height * 0.04),
            Center(child: TimerScreen(key: controller.timerScreenKey)),
            GestureDetector(
              onTap: () {
                if (controller.timerScreenKey.currentState?.durationInSeconds ==
                    0) {
                  controller.resendOtpApi(email);
                }
              },
              child: Center(
                child: AppText(
                  text: AppString.resendCode,
                  textSize: AppTextSize.textSize14,
                  fontWeight: AppTextWeight.mediumText,
                  color: Colors.black.withValues(alpha: 0.4),
                ),
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 20, vertical: 15),
      ),
    );
  }
}

final defaultPinTheme = PinTheme(
  width: 69,
  height: 64,
  textStyle: const TextStyle(fontSize: 22, color: Colors.black),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10),
    border: Border.all(color: Colors.grey.withValues(alpha: 0.7), width: 1),
  ),
);
