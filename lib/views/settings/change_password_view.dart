import '../../controllers/change_password_controller.dart';
import '../../utils/all_imports.dart';

class ChangePasswordView extends GetView<ChangePasswordController> {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true, title: AppString.changePassword),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            passwordField(),
            SizedBox(height: Get.height * 0.05),
            AppButton(
              text: AppString.update,
              onTap: () {
                controller.validateAndChangePassword();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget passwordField() {
    return Column(
      children: [
        /// Old Password
        Obx(
          () => AppTextField(
            borderColor: Colors.transparent,
            controller: controller.oldPasswordController,
            obscureText: !controller.showOldPassword.value,
            hintText: AppString.oldPassword,
            textAlignVertical: TextAlignVertical.center,
            inputBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 0.1),
            ),
            suffixIcon: GestureDetector(
              onTap: () {
                controller.showOldPassword.value = !controller.showOldPassword.value;
              },
              child: Container(
                color: Colors.transparent,
                child: AppText(
                  text:
                  controller.showOldPassword.value
                      ? AppString.hide
                      : AppString.show,
                  textSize: AppTextSize.textSize12,
                  color: Colors.black.withValues(alpha: 0.5),
                ).paddingOnly(top: 17),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),

        /// New Password
        Obx(
          () => AppTextField(
            borderColor: Colors.transparent,
            controller: controller.newPasswordController,
            obscureText: !controller.showNewPassword.value,
            hintText: AppString.newPassword,
            inputFormatters: [
              LengthLimitingTextInputFormatter(15)
            ],
            textAlignVertical: TextAlignVertical.center,
            onChanged: (val) => controller.updateNewPasswordStrength(val),
            inputBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 0.1),
            ),
            suffixIcon: GestureDetector(
              onTap: () {
                controller.showNewPassword.value = !controller.showNewPassword.value;
              },
              child: Container(
                color: Colors.transparent,
                child: AppText(
                  text:
                  controller.showNewPassword.value
                      ? AppString.hide
                      : AppString.show,
                  textSize: AppTextSize.textSize12,
                  color: Colors.black.withValues(alpha: 0.5),
                ).paddingOnly(top: 17),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Obx(
          () => _buildStrengthIndicator(
            controller.newPasswordStrength.value,
            controller.newPasswordController.text,
          ),
        ),

        /// Confirm Password
        Obx(
          () => AppTextField(
            borderColor: Colors.transparent,
            controller: controller.confirmPasswordController,
            obscureText: !controller.showConfirmPassword.value,
            hintText: AppString.confirmPassword,
            textAlignVertical: TextAlignVertical.center,
            onChanged: (val) => controller.updateConfirmPasswordStrength(val),
            inputBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black, width: 0.1),
            ),
            suffixIcon: GestureDetector(
              onTap: () {
                controller.showConfirmPassword.value = !controller.showConfirmPassword.value;
              },
              child: Container(
                color: Colors.transparent,
                child: AppText(
                  text:
                  controller.showConfirmPassword.value
                      ? AppString.hide
                      : AppString.show,
                  textSize: AppTextSize.textSize12,
                  color: Colors.black.withValues(alpha: 0.5),
                ).paddingOnly(top: 17),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Obx(
          () => _buildStrengthIndicator(
            controller.confirmPasswordStrength.value,
            controller.confirmPasswordController.text,
          ),
        ),
      ],
    );
  }

  Widget _buildStrengthIndicator(int strengthLevel, String password) {
    if (password.isEmpty) return const SizedBox.shrink();

    String strengthText = '';
    Color textColor = Colors.transparent;

    if (strengthLevel >= 5) {
      strengthText = AppString.strong.tr;
      textColor = const Color(0xff07B519);
    } else if (strengthLevel >= 3) {
      strengthText = AppString.medium.tr;
      textColor = const Color(0xffDF8C0F);
    } else {
      strengthText = AppString.weak.tr;
      textColor = const Color(0xffD84019);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(9, (index) {
            Color barColor = Colors.grey[300]!;

            if (index < 3 && strengthLevel > 0) {
              barColor = const Color(0xffD84019); // Weak
            } else if (index >= 3 && index < 6 && strengthLevel >= 3) {
              barColor = const Color(0xffDF8C0F); // Medium
            } else if (index >= 6 && index < 9 && strengthLevel >= 5) {
              barColor = const Color(0xff07B519); // Strong
            }

            return Expanded(
              child: Container(
                height: 4,
                margin: const EdgeInsets.symmetric(horizontal: 1),
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Text(
          strengthText,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
