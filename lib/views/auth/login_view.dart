import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:lazygarden/controllers/login_controller.dart';
import 'package:lazygarden/utils/all_enums.dart';
import 'package:lazygarden/utils/db_helper.dart';

import '../../generated/assets.dart';
import '../../routes/routes_page.dart';
import '../../utils/all_imports.dart';
import '../../utils/social_login_helper.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        isLeading: false,
        titleWidget: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: (){
                Get.offAllNamed(AppRoutes.dashBoardView);
              },
              child: AppText(
                text:AppString.guestLogin,
                color: AppColor.themeColor,
                textSize: 16,
                fontWeight: FontWeight.bold,
                underline: true,
                underlineColor: AppColor.themeColor,
                decorationThickness: 1.5,
              ),
            ),
            SizedBox(width: 10,)
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 15,
          children: [
            Image.asset(Assets.iconsSplashLogo, width: Get.width, height: 49),
            SizedBox(height: Get.height * 0.06),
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
            SizedBox(height: 10),
            Obx(
              () => AppTextField(
                obscureText: !controller.showPassword.value,
                textAlignVertical: TextAlignVertical.center,
                controller: controller.passwordController,
                title: AppString.password,
                hintText: AppString.enterPassword,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(25),
                  FilteringTextInputFormatter.deny(
                    RegExp(Utils().regexToRemoveEmoji),
                  ),
                ],
                suffixIcon: GestureDetector(
                  onTap: () {
                    controller.showPassword.value =
                        !controller.showPassword.value;
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: AppText(
                      text:
                          controller.showPassword.value
                              ? AppString.hide
                              : AppString.show,
                      textSize: AppTextSize.textSize12,
                      color: Colors.black.withValues(alpha: 0.5),
                    ).paddingOnly(
                      top: 17,
                      right: DbHelper().getLanguage() == "eng" ? 0 : 8,
                    ),
                  ),
                ),
              ),
            ),
            rememberMeRowWidget(),
            SizedBox(height: Get.height * 0.03),
            AppButton(
              text: AppString.logIn,
              onTap: () {
                controller.signIn();
              },
            ),
            loginWith(),
            socialLogin(),
          ],
        ).paddingSymmetric(horizontal: 20, vertical: 15),
      ),
      bottomNavigationBar: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontFamily: "Poppins",
            color: AppColor.blackColor,
            fontSize: AppTextSize.textSize14,
            fontWeight: AppTextWeight.semiBoldText,
            decorationThickness: 1.2,
          ),
          children: [
            TextSpan(
              style: TextStyle(
                fontSize: AppTextSize.textSize14,
                fontWeight: AppTextWeight.semiBoldText,
              ),
              text: AppString.dontHave.tr,
            ),
            TextSpan(
              text: AppString.signUp.tr,
              recognizer:
                  TapGestureRecognizer()
                    ..onTap = () {
                      Get.toNamed(
                        AppRoutes.signUpView,
                        arguments: ProfileType.fromSignup,
                      );
                    },
              style: TextStyle(
                fontSize: AppTextSize.textSize14,
                fontWeight: AppTextWeight.semiBoldText,
                color: AppColor.themeColor,
              ),
            ),
          ],
        ),
        maxLines: 3,
      ).paddingOnly(bottom: 20),
    );
  }

  Widget rememberMeRowWidget() {
    return Row(
      children: [
        /* GestureDetector(
          onTap: () {
            controller.isCheck.value = !controller.isCheck.value;
          },
          child: Obx(
            () => Container(
              margin: const EdgeInsets.only(right: 5),
              height: 14,
              width: 14,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: AppColor.whiteColor,
                border: Border.all(width: 0.5),
              ),

              child:
                  controller.isCheck.value
                      ? const Icon(
                        CupertinoIcons.checkmark_alt,
                        color: AppColor.blackColor,
                        size: 16,
                      )
                      : const SizedBox.shrink(),
            ),
          ),
        ),
        AppText(
          text: AppString.rememberMe,
          textSize: AppTextSize.textSize14,
        ).paddingOnly(top: 2),*/
        Spacer(),
        GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.forgotPasswordView);
          },
          child: AppText(
            text: "${AppString.forgotPassword.tr}?",
            textSize: AppTextSize.textSize12,
            color: AppColor.themeColor,
            underline: true,
            underlineColor: AppColor.themeColor,
            decorationThickness: 1,
          ),
        ),
      ],
    );
  }

  Widget loginWith() {
    return Row(
      children: [
        Expanded(child: Divider(indent: 20, thickness: 1, endIndent: 20)),
        AppText(text: AppString.orLoginWith, textSize: AppTextSize.textSize10),

        Expanded(child: Divider(endIndent: 20, thickness: 1, indent: 20)),
      ],
    );
  }

  Widget socialLogin() {
    return Row(
      spacing: 10,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            SocialLoginHelper.loginWithGoogle();
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.whiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2), // shadow color
                  spreadRadius: 2,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: CircleAvatar(
              backgroundColor: AppColor.whiteColor,
              radius: 30, // adjust size if needed
              child: Image.asset(
                Assets.iconsGoogle,
                height: 30,
              ), // example child
            ),
          ),
        ),

        // Image.asset(Assets.iconsFbLogin),
        Platform.isIOS
            ? GestureDetector(
              onTap: () {
                controller.appleLogin();
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.whiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2), // shadow color
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  backgroundColor: AppColor.whiteColor,
                  radius: 30, // adjust size if needed
                  child: Image.asset(
                    Assets.iconsAppleLogo,
                    height: 30,
                  ), // example child
                ),
              ),
            )
            : SizedBox.shrink(),
      ],
    );
  }
}
