import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../controllers/onboarding_controller.dart';
import '../../routes/routes_page.dart';
import '../../utils/all_imports.dart';

class OnboardingView extends StatelessWidget {
  OnboardingView({super.key});
  final controller = Get.put(OnBoardingController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemCount: controller.onBoardingData.length,
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (BuildContext context, int index) {
                  return Image.asset(
                    controller.onBoardingData[index].image ?? "",
                  );
                },
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          controller
                              .onBoardingData[controller.pagePosition.value]
                              .title
                              ?.tr,
                      style: const TextStyle(
                        fontSize: 22,
                        fontFamily: "Poppins",
                      ),
                    ),
                    TextSpan(
                      text:
                          controller
                              .onBoardingData[controller.pagePosition.value]
                              .colorTitle
                              ?.tr,
                      style: TextStyle(
                        color: AppColor.blackColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Obx(
              () => AppText(
                text:
                    controller
                        .onBoardingData[controller.pagePosition.value]
                        .description
                        ?.tr ??
                    "",
                textSize: 15,
                color: AppColor.blackColor.withValues(alpha: 0.7),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: controller.pageController,
                    count: controller.onBoardingData.length,
                    axisDirection: Axis.horizontal,
                    effect: ExpandingDotsEffect(
                      activeDotColor: AppColor.themeColor,
                      dotColor: AppColor.blackColor.withValues(alpha: 0.30),
                      dotHeight: 6.0,
                      dotWidth: 11.0,
                      expansionFactor: 2.1,
                      spacing: 4.0,
                    ),
                  ),
                  Obx(
                    () => AppButton(
                      text:
                          controller.pagePosition.value == 2
                              ? AppString.getStarted
                              : AppString.next,
                      onTap: () {
                        controller.pagePosition.value == 2
                            ? Get.offAllNamed(AppRoutes.logInView)
                            : controller.pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            );
                      },
                      width: 160.0,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
