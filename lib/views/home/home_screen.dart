import 'package:flutter/cupertino.dart';
import 'package:lazygarden/controllers/dashboard_controller.dart';
import 'package:lazygarden/controllers/home/calculate_fertilizer_controller.dart';
import 'package:lazygarden/controllers/home/home_controller.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_enums.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:lazygarden/utils/image_view.dart';
import 'package:lazygarden/views/auth/signup_view.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    final dates = controller.getWeekDates();

    return Scaffold(
      appBar: commonAppBar(
        isLeading: false,
        centerTitle: false,
        titleWidget: Row(
          children: [
            GestureDetector(
              onTap: () {
                Get.to(
                  SignupView(),
                  arguments: ProfileType.fromProfile,
                  transition: Transition.leftToRight,
                );
              },
              child: Icon(
                CupertinoIcons.profile_circled,
                color: AppColor.blackColor,
                size: 27,
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: AppText(
                text: "Hello ${DbHelper().getUserModel()?.name}",
                maxLines: 1,
                textSize: 20,
                color: AppColor.homeTextColor,
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.find<DashboardController>().scaffoldKey.currentState
                    ?.openEndDrawer();
              },
              child: Icon(Icons.menu, color: AppColor.blackColor, size: 24),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              controller.upcomingTaskLoad.value
                  ? Shimmer(
                    gradient: LinearGradient(
                      colors: [
                        Colors.grey.shade300,
                        Colors.grey.shade100,
                        Colors.grey.shade300,
                      ],
                      stops: const [0.1, 0.3, 0.4],
                      begin: Alignment(-1.0, -0.3),
                      end: Alignment(1.0, 0.3),
                    ),
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  )
                  : Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xffCECECE), width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColor.boxColorLight,
                                AppColor.boxColorDark,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 70,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  padding: EdgeInsets.zero,
                                  itemCount: dates.length,
                                  itemBuilder: (context, index) {
                                    final date = dates[index];
                                    String dayName = controller.dayName(
                                      date.weekday,
                                    );
                                    return dateContainer(
                                      dayName,
                                      date.day.toString(),
                                      date,
                                      index,
                                    );
                                  },
                                  separatorBuilder:
                                      (_, __) => const SizedBox(width: 25),
                                ),
                              ),

                              const SizedBox(height: 10),
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: AppColor.whiteColor.withOpacity(0.2),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      flex: 1,
                                      child: ImageView.rect(
                                        image:
                                            "${controller.getWeatherList[controller.selectedIndex.value]?.daytimeForecast.weatherCondition.iconBaseUri}.png",
                                        height: 25,
                                        width: 25,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          AppText(
                                            text:
                                                "${double.parse(controller.getWeatherList[controller.selectedIndex.value]?.maxTemperature.degrees.toString() ?? "0").toStringAsFixed(0)}° / ${double.parse(controller.getWeatherList[controller.selectedIndex.value]?.minTemperature.degrees.toString() ?? "0").toStringAsFixed(0)}°",
                                            textSize: 20,
                                            fontWeight: FontWeight.w600,
                                            color: AppColor.whiteColor,
                                          ),
                                          const SizedBox(height: 3),
                                          AppText(
                                            text:
                                                controller
                                                    .getWeatherList[controller
                                                        .selectedIndex
                                                        .value]
                                                    ?.daytimeForecast
                                                    .weatherCondition
                                                    .description
                                                    .text ??
                                                "",
                                            textSize: 12,
                                            color: AppColor.whiteColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 50),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        spacing: 2,
                                        children: [
                                          AppText(
                                            text:
                                                "${controller.getWeatherList[controller.selectedIndex.value]?.daytimeForecast.precipitation.probability.percent.toString() ?? "0"}%",
                                            textSize: 12,
                                            color: AppColor.whiteColor,
                                          ),
                                          AppText(
                                            text:
                                                "${controller.getWeatherList[controller.selectedIndex.value]?.daytimeForecast.precipitation.qpf.quantity ?? "0"} mm",
                                            textSize: 10,
                                            color: AppColor.whiteColor,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: AppText(
                                text: "Weekly Watering Recommendation",
                                textSize: 14,
                                color: AppColor.blackColor.withOpacity(0.7),
                                fontWeight: AppTextWeight.semiBoldText,
                              ),
                            ),
                            AppText(
                              text: "Premium",
                              textSize: 14,
                              color: AppColor.blackColor.withOpacity(0.7),
                              fontWeight: AppTextWeight.semiBoldText,
                            ),
                          ],
                        ).paddingSymmetric(horizontal: 10),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
              SizedBox(height: 20),
              Row(
                children: [
                  AppText(
                    text: "PFLEGEMASNAHME",
                    textSize: 12,
                    fontWeight: AppTextWeight.semiBoldText,
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () async {
                      Get.delete<CalculateFertilizerController>();
                      var a = await Get.toNamed(AppRoutes.calculateFertilizer);
                      if (a != null) {
                        controller.getUpComingTask();
                      }
                    },
                    child: Icon(Icons.add, size: 18),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Obx(
                () =>
                    controller.upcomingTaskLoad.value
                        ? Shimmer(
                          gradient: LinearGradient(
                            colors: [
                              Colors.grey.shade300,
                              Colors.grey.shade100,
                              Colors.grey.shade300,
                            ],
                            stops: const [0.1, 0.3, 0.4],
                            begin: Alignment(-1.0, -0.3),
                            end: Alignment(1.0, 0.3),
                          ),
                          child: Container(
                            height: 200,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                        : Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColor.greyColor.withOpacity(0.25),
                          ),
                          child: Column(
                            children: [
                              controller.upComingTask.isEmpty
                                  ? AppEmptyWidget(text: "No Task Found")
                                  : ListView.separated(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),

                                    itemBuilder: (context, index) {
                                      var data = controller.upComingTask[index];
                                      return Row(
                                        children: [
                                          Expanded(
                                            child: AppText(
                                              text:
                                                  data?.categoryDetail?.name ??
                                                  "",
                                              color: AppColor.themeColor,
                                              textSize: 14,
                                              fontWeight:
                                                  AppTextWeight.semiBoldText,
                                            ),
                                          ),
                                          AppText(
                                            text: data?.reminderDate ?? "",
                                            color: AppColor.blackColor,
                                            fontWeight:
                                                AppTextWeight.mediumText,
                                          ),
                                          SizedBox(width: 10),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 5.0,
                                            ),
                                            child: Icon(
                                              Icons.arrow_forward_ios,
                                              size: 15,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return SizedBox(height: 30);
                                    },
                                    itemCount: controller.upComingTask.length,
                                  ),
                            ],
                          ),
                        ),
              ),
            ],
          ).paddingSymmetric(horizontal: 20, vertical: 20),
        ),
      ),
    );
  }

  Widget dateContainer(
    String label,
    String dayNumber,
    DateTime date,
    int index,
  ) {
    return Obx(() {
      bool isSelected =
          controller.selectedDate.value.year == date.year &&
          controller.selectedDate.value.month == date.month &&
          controller.selectedDate.value.day == date.day;

      return GestureDetector(
        onTap: () {
          controller.selectedDate.value = date;
          controller.selectedIndex.value = index;
        },
        child: Container(
          width: 50,
          padding: const EdgeInsets.only(top: 20, bottom: 12),
          decoration:
              isSelected
                  ? BoxDecoration(
                    color: AppColor.whiteColor.withOpacity(0.12),

                    border: Border(
                      top: BorderSide.none,
                      left: BorderSide(color: AppColor.whiteColor, width: 1.2),
                      right: BorderSide(color: AppColor.whiteColor, width: 1.2),
                      bottom: BorderSide(
                        color: AppColor.whiteColor,
                        width: 1.2,
                      ),
                    ),
                  )
                  : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText(
                text: label,
                textSize: 12,
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 6),
              AppText(
                text: dayNumber,
                textSize: 12,
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      );
    });
  }
}
