import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:lazygarden/controllers/sign_up_controller.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_enums.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../utils/db_helper.dart';

class SignupView extends StatelessWidget {
   SignupView({super.key});
final controller = Get.put(SignUpController());
  @override
  Widget build(BuildContext context) {
    if (Get.arguments == ProfileType.fromProfile) {
      controller.getProfileApi();
      controller.isRainReminder.value =
          DbHelper().getUserModel()?.isRainNotification.toString() == "1";
      controller.isWaterReminder.value =
          DbHelper().getUserModel()?.isWaterNotification.toString() == "1";
    }
    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        title:
            Get.arguments == ProfileType.fromSignup
                ? ""
                : AppString.editProfile,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Get.arguments == ProfileType.fromSignup
                ? AppText(
                  text: AppString.signUp,
                  textSize: AppTextSize.textSize25,
                  fontWeight: AppTextWeight.boldText,
                )
                : SizedBox.shrink(),
            SizedBox(height: 20),
            uploadImageWidget(),
            SizedBox(height: 20),
            const SizedBox(height: 10),
            AppTextField(
              controller: controller.nameController,
              title: "First Name",
              hintText: "Enter First Name",
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
            ),
            Get.arguments == ProfileType.fromProfile
                ? Column(
                  children: [
                    const SizedBox(height: 20),
                    AppTextField(
                      title: "Last Name",
                      hintText: "Enter Last Name",
                      inputFormatters: [LengthLimitingTextInputFormatter(20)],
                    ),
                    const SizedBox(height: 20),
                  ],
                )
                : SizedBox.shrink(),
            Get.arguments == ProfileType.fromProfile
                ? SizedBox.shrink()
                : SizedBox(height: 20),

            AppTextField(
              readOnly: Get.arguments == ProfileType.fromProfile,
              controller: controller.emailController,
              title: AppString.email,
              hintText: AppString.enterEmail,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            Obx(
              () =>
                  controller.profileData.value?.phoneNumber == null &&
                          Get.arguments == ProfileType.fromProfile
                      ? SizedBox.shrink()
                      : AppTextField(
                        readOnly: Get.arguments == ProfileType.fromProfile,
                        controller: controller.phoneNumberController,
                        title: AppString.phoneNumber,
                        hintText: AppString.enterPhoneNumber,
                        prefix:
                            Get.arguments == ProfileType.fromProfile
                                ? SizedBox.shrink()
                                : GestureDetector(
                                  onTap: () {
                                    controller.openCountryPicker();
                                  },
                                  child: Obx(
                                    () => Padding(
                                      padding: const EdgeInsets.only(
                                        left: 0,
                                        top: 0,
                                        right: 15,
                                      ),
                                      child: AppText(
                                        text: controller.phoneCode.value,
                                        textSize: 14,
                                        color: AppColor.blackColor,
                                      ),
                                    ),
                                  ),
                                ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(15),
                        ],
                      ),
            ),

            SizedBox(height: 20),
            Get.arguments == ProfileType.fromSignup
                ? passwordField()
                : SizedBox.shrink(),

            Get.arguments == ProfileType.fromSignup
                ? SizedBox.shrink()
                : AppTextField(
                  controller: controller.locationController,
                  title: "Address",
                  readOnly: true,
                  hintText: AppString.enterYourLocation,
                ),
            SizedBox(height: 20),
            AppTextField(
              controller: controller.bioController,
              title: AppString.bio,
              maxLines: 5,
              hintText: AppString.enterBio,
              inputFormatters: [LengthLimitingTextInputFormatter(40)],
            ),
            SizedBox(height: 20),
            /* Get.arguments == ProfileType.fromSignup
                ? acceptTermsWidget()
                : SizedBox.shrink(),*/
            SizedBox(height: Get.arguments == ProfileType.fromSignup ? 20 : 0),
            Center(
              child: AppButton(
                text:
                    Get.arguments == ProfileType.fromSignup
                        ? AppString.signUp
                        : AppString.update,
                onTap: () {
                  Get.arguments == ProfileType.fromSignup
                      ? controller.signUpApi()
                      : controller.updateProfile();
                },
              ),
            ),

            Get.arguments != ProfileType.fromSignup
                ? Column(
                  children: [
                    SizedBox(height: 20),
                    AppButton(
                      text: AppString.deleteAccount,
                      onTap: () {
                        // Get.toNamed(AppRoutes.changePassword);
                      },
                    ),
                  ],
                )
                : SizedBox.shrink(),
            SizedBox(height: 20),

            Get.arguments == ProfileType.fromSignup
                ? loginWidget()
                : SizedBox.shrink(),
          ],
        ).paddingSymmetric(horizontal: 20, vertical: 15),
      ),
    );
  }

  Widget uploadImageWidget() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Obx(
            () => CircleAvatar(
              backgroundColor: Colors.white.withValues(alpha: 0.8),
              radius: 77,
              backgroundImage:
                  controller.imagePath.isNotEmpty &&
                          !controller.imagePath.contains("http")
                      ? FileImage(File(controller.imagePath.value))
                      : controller.imagePath.isNotEmpty &&
                          controller.imagePath.contains("http")
                      ? NetworkImage(controller.imagePath.value)
                      : null,
              child:
                  controller.imagePath.isEmpty
                      ? CircleAvatar(
                        radius: 77,
                        backgroundColor: Colors.grey.withValues(alpha: 0.1),
                        child: Icon(Icons.person),
                      )
                      : null,
            ),
          ),
          GestureDetector(
            onTap: () {
              controller.cameraHelper.openImagePicker();
            },
            child: CircleAvatar(
              radius: 13.5,
              backgroundColor: AppColor.themeColor,
              child: Icon(
                CupertinoIcons.camera_fill,
                color: AppColor.whiteColor,
                size: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget passwordField() {
    return Obx(
      () => Column(
        children: [
          AppTextField(
            controller: controller.passwordController,
            title: AppString.password,
            obscureText: !controller.showPassword.value,
            hintText: AppString.enterPassword,
            inputFormatters: [LengthLimitingTextInputFormatter(25)],
            textAlignVertical: TextAlignVertical.center,
            suffixIcon: GestureDetector(
              onTap: () {
                controller.showPassword.value = !controller.showPassword.value;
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
                ).paddingOnly(top: 17),
              ),
            ),
          ),
          SizedBox(height: 20),
          AppTextField(
            controller: controller.confirmPasswordController,
            title: AppString.confirmPassword,
            obscureText: !controller.showConfirmPassword.value,
            hintText: AppString.confirmPassword,
            textAlignVertical: TextAlignVertical.center,
            suffixIcon: GestureDetector(
              onTap: () {
                controller.showConfirmPassword.value =
                    !controller.showConfirmPassword.value;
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
        ],
      ),
    );
  }

  Widget acceptTermsWidget() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            controller.isTermsAndConditions.value =
                !controller.isTermsAndConditions.value;
          },
          child: Obx(
            () => Container(
              margin: const EdgeInsets.only(right: 8),
              height: 14,
              width: 14,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: AppColor.whiteColor,
                border: Border.all(width: 0.5),
              ),
              child:
                  controller.isTermsAndConditions.value
                      ? const Icon(
                        CupertinoIcons.checkmark_alt,
                        color: AppColor.blackColor,
                        size: 14,
                      )
                      : const SizedBox.shrink(),
            ),
          ),
        ),
        Expanded(
          child: AppText(
            text: AppString.signupForNewsletter,
            textSize: AppTextSize.textSize14,
          ),
        ),
      ],
    );
  }

  Widget loginWidget() {
    return Center(
      child: RichText(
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
              text: AppString.alreadyHaveAcc.tr,
            ),
            TextSpan(
              text: AppString.logIn.tr,
              recognizer: TapGestureRecognizer()..onTap = () => Get.back(),
              style: TextStyle(
                color: AppColor.themeColor,
                fontSize: AppTextSize.textSize14,
                fontWeight: AppTextWeight.semiBoldText,
              ),
            ),
          ],
        ),
        maxLines: 3,
      ).paddingOnly(bottom: 10),
    );
  }
}
