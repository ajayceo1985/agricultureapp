import 'package:flutter/material.dart';
import 'package:lazygarden/controllers/home/planner_controller.dart';
import 'package:lazygarden/data/network/api_constants.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';
import 'package:lazygarden/utils/image_view.dart';

import '../../utils/photo_page_view.dart';

class PlannerScreen extends StatelessWidget {
  PlannerScreen({super.key});
  final controller = Get.put(PlannerController());
  @override
  Widget build(BuildContext context) {
    // controller.getStatistics();
    // controller.getPlanner();

    return Scaffold(
      floatingActionButton: Obx(
        () =>
            controller.currentIndex.value == 2
                ? FloatingActionButton(
                  onPressed: () {
                    controller.cameraHelper.openImagePicker();
                  },
                  backgroundColor: AppColor.themeColor,
                  child: Icon(Icons.add, color: AppColor.whiteColor),
                )
                : SizedBox.shrink(),
      ),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        backgroundColor: AppColor.whiteColor,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(80),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(
                    text: DateTime.now().year.toString() ?? "0",
                    textSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  // Icon(Icons.arrow_drop_down_sharp),
                ],
              ),
              TabBar(
                controller: controller.tabController,
                isScrollable: false,
                labelColor: AppColor.themeColor,
                unselectedLabelColor: Colors.black87,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                indicatorColor: Colors.white,
                indicatorWeight: 3,
                tabs: controller.tabs.map((t) => Tab(text: t)).toList(),
              ),
            ],
          ),
        ),
      ),

      body: TabBarView(
        controller: controller.tabController,
        children: [plannerWidget(), statisticWidget(), galleryWidget()],
      ),
    );
  }

  Widget plannerWidget() {
    return Obx(
      () => Column(
        children: [
          SizedBox(height: 10),
          Expanded(
            child:
                controller.plannerList.isEmpty
                    ? AppEmptyWidget(text: "No data found!")
                    : ListView.separated(
                      physics: ClampingScrollPhysics(),
                      itemBuilder: (context, plannerIndex) {
                        var data = controller.plannerList[plannerIndex];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppText(
                              text: data?.monthName ?? "",
                              textSize: 18,
                              fontWeight: AppTextWeight.boldText,
                            ),
                            SizedBox(height: 10),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                              margin: EdgeInsets.symmetric(horizontal: 10),

                              decoration: BoxDecoration(
                                color: Color(0xffF1FFEE),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, dateIndex) {
                                  var dateData = data?.events?[dateIndex];
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        text: controller.formatDate(
                                          dateData?.date ?? "",
                                        ),
                                        textSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      ListView.separated(
                                        padding: EdgeInsets.only(top: 10),
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, categoryIndex) {
                                          var categoryData =
                                              dateData
                                                  ?.activities?[categoryIndex];
                                          return Column(
                                            children: [
                                              Row(
                                                spacing: 10,
                                                children: [
                                                  CircleAvatar(
                                                    backgroundColor:
                                                        AppColor.themeColor,
                                                    radius: 5,
                                                  ),
                                                  AppText(
                                                    text:
                                                        categoryData?.title ??
                                                        "",
                                                    textSize: 13,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          );
                                        },
                                        separatorBuilder: (context, index) {
                                          return SizedBox(height: 10);
                                        },
                                        itemCount:
                                            dateData?.activities?.length ?? 0,
                                      ),
                                    ],
                                  );
                                },
                                separatorBuilder: (
                                  BuildContext context,
                                  int index,
                                ) {
                                  return SizedBox(height: 20);
                                },
                                itemCount: data?.events?.length ?? 0,
                              ),
                            ),
                            /*           ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            text: "Pflegemansnahme",
                            textSize: 13,
                            fontWeight: AppTextWeight.semiBoldText,
                            color: AppColor.themeColor,
                          ),
                          SizedBox(height: 24),
                          AppText(
                            text: "November 2025",
                            textSize: 13,
                            fontWeight: AppTextWeight.semiBoldText,
                            color: AppColor.blackColor.withOpacity(0.7),
                          ),
                          SizedBox(height: 7),
                          AppText(
                            text: "Dungung Spezial",
                            textSize: 13,
                            fontWeight: AppTextWeight.semiBoldText,
                            color: AppColor.blackColor.withOpacity(0.7),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return SizedBox(height: 20);
                    },
                    itemCount: 3,
                  ),*/
                          ],
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 30);
                      },
                      itemCount: controller.plannerList.length,
                    ),
          ),
        ],
      ),
    );
  }

  Widget statisticWidget() {
    return Obx(
      () => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppText(
              text: DateTime.now().year.toString() ?? "0",
              textSize: 16,
              fontWeight: AppTextWeight.semiBoldText,
            ),
            SizedBox(height: 20),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                var categoryList = controller.statisticsList[index];
                return Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 15,
                          child: Divider(color: AppColor.greyColor),
                        ),
                        SizedBox(width: 5),
                        AppText(
                          text: categoryList?.category.toString() ?? "",
                          textSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: 5),
                        Expanded(child: Divider(color: AppColor.greyColor)),
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: AppColor.themeColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: AppText(
                            text: "${categoryList?.totalTask} Mal",
                            textSize: 8,
                            color: AppColor.whiteColor,
                          ),
                        ),
                      ],
                    ),
                    ListView.separated(
                      padding: EdgeInsets.only(top: 10),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, detailIndex) {
                        var categoryElement = categoryList?.stats?[detailIndex];
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColor.themeColor,
                              radius: 5,
                            ),
                            SizedBox(width: 10),
                            // Label
                            AppText(
                              text: categoryElement?.label.toString() ?? "",
                              maxLines: 2, // wrap text up to 2 lines
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(width: 10),
                            Spacer(),
                            valueWidget(categoryElement?.value?.toString()),
                          ],
                        );
                      },
                      separatorBuilder:
                          (context, index) => SizedBox(height: 20),
                      itemCount: categoryList?.stats?.length ?? 0,
                    ),
                  ],
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(height: 30);
              },
              itemCount: controller.statisticsList.length,
            ),
          ],
        ).paddingSymmetric(horizontal: 20),
      ),
    );
  }

  Widget valueWidget(String? value) {
    final displayValue =
        (value == null || value == "" || value == "0") ? "-" : value;
    if (displayValue.length >= 10) {
      return Expanded(
        child: AppText(
          text: displayValue,
          color: AppColor.greyColor,
          textAlign: TextAlign.right,
        ),
      );
    } else {
      return AppText(
        text: displayValue,
        color: AppColor.greyColor,
        textAlign: TextAlign.right,
      );
    }
  }

  Widget galleryWidget() {
    return Obx(
      () =>
          controller.getGalleryImageList.isEmpty
              ? AppEmptyWidget(text: "No Image Found!")
              : Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  physics: ClampingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 9,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemCount:
                      controller.getGalleryImageList.length, // sample count
                  itemBuilder: (context, index) {
                    var data = controller.getGalleryImageList[index];
                    return GestureDetector(
                      onTap: () {
                        Get.to(
                          PhotoViewPage(
                            url: "${ApiConstants.imageUrl}${data?.image}",
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: ImageView.rect(
                          image: "${ApiConstants.imageUrl}${data?.image}",
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
