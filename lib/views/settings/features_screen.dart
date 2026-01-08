import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/all_imports.dart';

class FeaturesScreen extends StatelessWidget {
  const FeaturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        title: Get.arguments,
        backButtonColor: Color(0xffC5C5C5),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Center(
          child: Column(
            children: [
              Image.asset(Assets.imagesComingSoon, height: 265),
              SizedBox(height: 20),
              AppText(
                text: AppString.thisFeature,
                textSize: AppTextSize.textSize20,
                fontWeight: AppTextWeight.mediumText,
                lineHeight: 1.4,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
