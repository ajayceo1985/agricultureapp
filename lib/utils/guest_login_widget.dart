import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lazygarden/data/network/api_constants.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../generated/assets.dart';
import '../routes/routes_page.dart';
import 'app_text.dart';
import 'app_text_size.dart';

class AppGuestLoginWidget extends StatelessWidget {
  final String? text;
  final double? height;
  final double? fontSize;
  const AppGuestLoginWidget({super.key, this.text, this.height, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            Assets.iconsAiLogo,
            height: height ?? Get.height * 0.15,
            width: 160,
          ),
          SizedBox(height: 20),
          AppText(
            text: AppString.guestText,
            textSize: 16,
            lineHeight: 1.5,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: 20),
          AppButton(
            text: AppString.logIn,
            onTap: () {
              Get.offAllNamed(AppRoutes.logInView);
            },
          ),
        ],
      ),
    );
  }
}
