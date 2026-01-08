import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../generated/assets.dart';
import 'app_text.dart';
import 'app_text_size.dart';

class AppEmptyWidget extends StatelessWidget {
  final String? text;
  final double? height;
  final double? fontSize;
  const AppEmptyWidget({super.key, this.text, this.height, this.fontSize});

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
          AppText(
            text: text ?? "",
            textSize: 16,
            textAlign: TextAlign.center,
            lineHeight: 1.3,
            fontWeight: FontWeight.bold,
          ),
        ],
      ).paddingSymmetric(horizontal: 15)
    );
  }
}
