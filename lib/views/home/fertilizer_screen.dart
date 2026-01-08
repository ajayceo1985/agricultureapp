import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';
import 'package:lazygarden/utils/db_helper.dart';
import '../../controllers/home/fertilizer_controller.dart';
import '../../utils/all_imports.dart';
import '../../utils/common_dialog.dart';

class FertilizerScreen extends StatelessWidget {
  FertilizerScreen({super.key});
  final controller = Get.put(FertilizerController());
  @override
  Widget build(BuildContext context) {
    controller.userOrder.value = DbHelper().getIsUserOrder() ?? false;
    return Scaffold(
      appBar: commonAppBar(isLeading: false, title: AppString.fertilizerPlan),
      body:
          DbHelper().getUserModel()?.subscribe.toString() != "2" &&
                  DbHelper().getUserModel()?.subscribe.toString() != "3"
              ? Column(
                spacing: 20,
                children: [
                  Obx(
                    () =>
                        controller.customList.isEmpty
                            ? AppEmptyWidget(text: AppString.freeVersion)
                            : freeCustomRecommendation(),
                  ),
                  Row(
                    children: [
                      Spacer(),
                      Obx(
                        () => AppText(
                          text:
                              "${AppString.youUsed.tr} ${controller.customList.isEmpty ? "0" : controller.customList[0]?.totalCalculations.toString() ?? "0"}/3",
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                  AppButton(
                    text: AppString.calculateFertilizer,
                    onTap: () async {
                      if (controller.customList.isEmpty) {
                        var a = await Get.toNamed(
                          AppRoutes.calculateFertilizer,
                        );
                        if (a != null) {
                          controller.calculateFertilizer();
                        }
                      } else {
                        DialogHelper.successDialog(
                          title: AppString.alert,
                          message: AppString.whenYouCalculate,
                          onTap: () async {
                            Get.back();
                            var a = await Get.toNamed(
                              AppRoutes.calculateFertilizer,
                            );
                            if (a != null) {
                              controller.calculateFertilizer();
                            }
                          },
                        );
                      }
                    },
                  ).paddingSymmetric(horizontal: 20),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyle(
                        color: Colors.black,
                        height: 1.5,
                        fontSize: 14,
                      ),
                      children: [
                        TextSpan(text: AppString.buy.tr),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: GestureDetector(
                            onTap: () async {
                              var a = await Get.toNamed(
                                AppRoutes.subscriptionScreen,
                              );
                              if (a != null) {
                                Get.back();
                                Utils.sucessSnackBar(
                                  AppString.subscriptionPurchase,
                                );
                              }
                            },
                            child: Text(
                              AppString.premium.tr,
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                        TextSpan(text: AppString.forFertilizer.tr),
                      ],
                    ),
                  ).paddingSymmetric(horizontal: 20),
                ],
              )
              : DefaultTabController(
                length: 4,
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width * 0.05,
                      ),
                      child: AppTextField(
                        controller: controller.lawnSizeController,
                        hintText: AppString.enterLawnSize,
                        title: AppString.lawnSizeM,
                        keyboardType: TextInputType.number,
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 20,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              controller.hideKeyboard(context);
                              controller.lawnSizeUpdate();
                            },
                            child: AppText(
                              text: AppString.update,
                              textSize: 13,
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    const TabBar(
                      labelColor: AppColor.themeColor,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: AppColor.themeColor,
                      tabs: [
                        Tab(text: "Basic"),
                        Tab(text: "Average"),
                        Tab(text: "Best"),
                        Tab(text: "Custom"),
                      ],
                    ),

                    Expanded(
                      child: TabBarView(
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          basicRecommendation(),
                          averageRecommendation(),
                          bestRecommendation(),
                          customRecommendation(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
    );
  }

  oldTabView(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.05,
            ),
            child: AppTextField(
              controller: controller.lawnSizeController,
              hintText: AppString.enterLawnSize,
              title: AppString.lawnSizeM,
              keyboardType: TextInputType.number,
              suffixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                child: GestureDetector(
                  onTap: () {
                    controller.hideKeyboard(context);
                    controller.lawnSizeUpdate();
                  },
                  child: AppText(
                    text: AppString.update,
                    textSize: 13,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          TabBar(
            controller: controller.tabController,
            labelColor: AppColor.themeColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColor.themeColor,
            tabs: [
              Tab(text: "Basic"),
              Tab(text: AppString.average.tr),
              Tab(text: AppString.best.tr),
              Tab(text: AppString.custom.tr),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              physics: NeverScrollableScrollPhysics(),
              children: [
                basicRecommendation(),
                averageRecommendation(),
                bestRecommendation(),
                customRecommendation(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Expanded(
          child: AppText(
            text: AppString.month,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: AppText(
            text: AppString.fertilizer,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: AppText(
            text: AppString.quantity,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 20),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Expanded(
          child: AppText(
            text: AppString.lawnSize,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: AppText(
            text: AppString.fertilizer,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(
          child: AppText(
            text: AppString.totalQuantity,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 20),
      ],
    );
  }

  Widget _buildDataRows(List<dynamic> recommendationList, type) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: recommendationList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = recommendationList[index];
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: AppText(
                text: item?.month ?? "-",
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
            Expanded(
              child: AppText(
                text: item?.pesticideName ?? "-",
                textSize: 14,
                maxLines: 2,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.08),
            Expanded(
              child: AppText(
                text: () {
                  double grams =
                      double.parse(item?.quantityPerSqm?.toString() ?? "0") *
                      controller.lawnSize.value;
                  if (grams < 1000) {
                    return "${grams.toStringAsFixed(0)} g";
                  } else {
                    double kg = grams / 1000;
                    return "${kg.toStringAsFixed(0)} kg";
                  }
                }(),
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: 10),
            type == 0
                ? GestureDetector(
                  onTap: () {
                    controller.resetSuggestionList(item?.id);
                  },
                  child: Icon(Icons.delete, color: Colors.red),
                )
                : SizedBox.shrink(),
            type == 0 ? SizedBox(width: 5) : SizedBox.shrink(),
            GestureDetector(
              onTap: () {
                Get.toNamed(
                  AppRoutes.fertilizerSuggestionPlan,
                  arguments: {
                    "month": item?.month,
                    "pesticideName": item?.pesticideName,
                    "quantityPerSqm": item?.quantityPerSqm,
                    "id": item?.id,
                    "variantId": item?.variantId,
                    "pesticideId": item?.pesticideId,
                    "nitrogen": item?.nitrogen,
                    "phosphorus": item?.phosphorus,
                    "cadmium": item?.cadmium,
                  },
                );
              },
              child: Icon(Icons.edit, size: 20),
            ),
          ],
        ).paddingOnly(top: 20);
      },
    );
  }

  Widget _buildDataRowsFree(List<dynamic> recommendationList, type) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: recommendationList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = recommendationList[index];
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: AppText(
                text: item?.lawnSize.toString() ?? "-",
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
            Expanded(
              child: AppText(
                text: item?.pesticideName ?? "-",
                textSize: 14,
                maxLines: 2,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.08),
            Expanded(
              child: AppText(
                text: () {
                  double grams =
                      double.parse(item?.quantityPerSqm?.toString() ?? "0") *
                      double.parse(item?.lawnSize.toString() ?? "0");
                  if (grams < 1000) {
                    return "${grams.toStringAsFixed(0)} g";
                  } else {
                    double kg = grams / 1000;
                    return "${kg.toStringAsFixed(0)} kg";
                  }
                }(),
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: 10),
            GestureDetector(
              onTap: () async {
                var a = await Get.toNamed(
                  AppRoutes.calculateFertilizer,
                  arguments: {
                    "pesticideName": item?.pesticideName,
                    "quantityPerSqm": item?.quantityPerSqm,
                    "id": item?.id,
                    "lawnSize": item?.lawnSize,
                    "nitrogen": item?.nitrogen,
                    "phosphorus": item?.phosphorus,
                    "cadmium": item?.cadmium,
                  },
                );
                if (a != null) {
                  controller.calculateFertilizer();
                }
              },
              child: Icon(Icons.edit, size: 20),
            ),
          ],
        ).paddingOnly(top: 20);
      },
    );
  }

  Widget basicRecommendation() {
    return _buildRecommendationTab(controller.basicRecommendationList, 3);
  }

  Widget averageRecommendation() {
    return _buildRecommendationTab(controller.averageRecommendationList, 2);
  }

  Widget bestRecommendation() {
    return _buildRecommendationTab(controller.bestRecommendationList, 1);
  }

  Widget customRecommendation() {
    return _buildRecommendationTab(controller.customList, 0);
  }

  Widget freeCustomRecommendation() {
    return _buildFreeRecommendationTab(controller.customList, 0);
  }

  Widget _buildFreeRecommendationTab(List<dynamic> recommendationList, type) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(Get.context!).size.width * 0.05,
      ),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.02),
          Obx(
            () =>
                recommendationList.isEmpty ? SizedBox.shrink() : _buildHeader(),
          ),
          SizedBox(height: 10),
          Obx(
            () =>
                recommendationList.isEmpty
                    ? AppEmptyWidget(text: AppString.noDataFound)
                    : _buildDataRowsFree(recommendationList, 0),
          ),
          SizedBox(height: 10),
          Obx(
            () =>
                recommendationList.isEmpty
                    ? SizedBox.shrink()
                    : _buildTotals(
                      controller.totalCustomNitrogenValue.value.toStringAsFixed(
                        2,
                      ),
                      controller.totalCustomPhosphorusValue.value
                          .toStringAsFixed(2),
                      controller.totalCustomCadmiumValue.value.toStringAsFixed(
                        2,
                      ),
                    ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationTab(List<dynamic> recommendationList, type) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(Get.context!).size.width * 0.05,
      ),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.02),
          Obx(
            () =>
                recommendationList.isEmpty
                    ? SizedBox.shrink()
                    : _buildHeaderRow(),
          ),
          SizedBox(height: 10),
          Obx(
            () =>
                recommendationList.isEmpty
                    ? AppEmptyWidget(text: AppString.noDataFound)
                    : _buildDataRows(recommendationList, type),
          ),
          SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.03),
          type == 3
              ? Obx(
                () => _buildTotals(
                  controller.totalBasicNitrogenValue.value.toStringAsFixed(2),
                  controller.totalBasicPhosphorusValue.value.toStringAsFixed(2),
                  controller.totalBasicCadmiumValue.value.toStringAsFixed(2),
                ),
              )
              : SizedBox.shrink(),
          type == 2
              ? Obx(
                () => _buildTotals(
                  controller.totalAverageNitrogenValue.value.toStringAsFixed(2),
                  controller.totalAveragePhosphorusValue.value.toStringAsFixed(
                    2,
                  ),
                  controller.totalAverageCadmiumValue.value.toStringAsFixed(2),
                ),
              )
              : SizedBox.shrink(),
          type == 1
              ? Obx(
                () => _buildTotals(
                  controller.totalBestNitrogenValue.value.toStringAsFixed(2),
                  controller.totalBestPhosphorusValue.value.toStringAsFixed(2),
                  controller.totalBestCadmiumValue.value.toStringAsFixed(2),
                ),
              )
              : SizedBox.shrink(),
          type == 0
              ? Obx(
                () =>
                    recommendationList.isEmpty
                        ? SizedBox.shrink()
                        : _buildTotals(
                          controller.totalCustomNitrogenValue.value
                              .toStringAsFixed(2),
                          controller.totalCustomPhosphorusValue.value
                              .toStringAsFixed(2),
                          controller.totalCustomCadmiumValue.value
                              .toStringAsFixed(2),
                        ),
              )
              : SizedBox.shrink(),
          SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.03),
          Obx(
            () =>
                recommendationList.isEmpty
                    ? SizedBox.shrink()
                    : Row(
                      children: [
                        AppText(text: AppString.doYouWantToProceed),
                        SizedBox(width: 10),
                        Expanded(
                          child: AppButton(
                            text: AppString.yes,
                            onTap: () {
                              if (type == 0) {
                                DialogHelper.showDividerDialog(
                                  isCloseBtn: true,
                                  onTap: () {
                                    Get.back();
                                    controller.addProductToCart(
                                      recommendationList,
                                    );
                                  },
                                  title: AppString.alert,
                                  message: AppString.allOfYouFertilizer,
                                );
                              } else {
                                DialogHelper.showDividerDialog(
                                  isCloseBtn: true,
                                  onTap: () {
                                    Get.back();
                                    controller.addProductToCart(
                                      recommendationList,
                                    );
                                  },
                                  title: AppString.alert,
                                  message: AppString.weAddFertilizer,
                                );
                              }
                            },
                            height: 30,
                            borderRadius: 10,
                            textSize: 13,
                          ),
                        ),
                      ],
                    ),
          ),
          SizedBox(height: 10),
          _buildPurchaseRow(recommendationList),
          type == 0
              ? SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.03)
              : SizedBox(),
          type == 0
              ? AppButton(
                text: AppString.addNewFertilizer,
                onTap: () async {
                  controller.monthController.clear();
                  controller.fertilizerController.clear();
                  controller.quantityPerSquareMeter.clear();
                  controller.selectedNitrogen.value = 0;
                  var a = await Get.toNamed(AppRoutes.fertilizerSuggestionPlan);
                  if (a != null) {
                    controller.getFertilizerList();
                  }
                },
              )
              : SizedBox(),
          /*   type == 0
              ? DbHelper().getUserModel()?.subscribe.toString() != "2" &&
                      DbHelper().getUserModel()?.subscribe.toString() != "3"
                  ? Row(
                    children: [
                      Spacer(),
                      Obx(
                        () => AppText(
                          text: "You used: ${recommendationList.length}/3",
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                  )
                  : SizedBox.shrink()
              : SizedBox(),*/
          type == 0
              ? SizedBox(height: MediaQuery.of(Get.context!).size.height * 0.02)
              : SizedBox(),
          type == 0
              ? AppButton(
                text: AppString.createYourOwn,
                onTap: () async {
                  var a = await Get.toNamed(AppRoutes.createYourOwnScreen);
                  if (a != null) {
                    controller.getFertilizerList();
                  }
                },
              )
              : SizedBox(),
          SizedBox(height: 20),
          /*  type == 0 &&
                  DbHelper().getUserModel()?.subscribe.toString() != "2" &&
                  DbHelper().getUserModel()?.subscribe.toString() != "3"
              ? AppButton(
                text: "Buy Premium to create ur Fertilizer Plan",
                onTap: () async {
                  var a = await Get.toNamed(AppRoutes.subscriptionScreen);
                  if (a != null) {
                    controller.getProfileApi();
                  }
                },
              )
              : SizedBox.shrink(),*/
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildTotals(nValue, pValue, kValue) {
    return Table(
      border: TableBorder.all(color: Colors.black12),
      columnWidths: const {
        0: FlexColumnWidth(1.5),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.blue.shade50),
          children: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.nutritions,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "N",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "P",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "K",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        TableRow(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.total,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$nValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$pValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$kValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Widget _buildAddToCartRow() {
  //   return Row(
  //     children: [
  //       const Expanded(
  //         child: AppText(
  //           text: "Do you want everything into cart?",
  //           fontWeight: FontWeight.w500,
  //         ),
  //       ),
  //       GestureDetector(
  //         onTap: () {
  //           controller.addProductToCart();
  //         },
  //         child: Container(
  //           decoration: BoxDecoration(
  //             color: AppColor.themeColor,
  //             borderRadius: BorderRadius.circular(10),
  //           ),
  //           child: const Padding(
  //             padding: EdgeInsets.all(8.0),
  //             child: AppText(
  //               text: "Add to cart",
  //               color: AppColor.whiteColor,
  //               fontWeight: FontWeight.w500,
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
  Widget _buildPurchaseRow(List<dynamic> recommendationList) {
    return Row(
      children: [
        const Expanded(
          child: AppText(
            text: AppString.haveYouPurchasedFertilizer,
            fontWeight: FontWeight.w500,
          ),
        ),
        GestureDetector(
          onTap: () {
            for (var element in recommendationList) {
              controller.userSelectedRecommendation.add(
                element?.id.toString() ?? "0",
              );
            }
            controller.markAllAsPurchased();
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.themeColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.yes,
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColor.greyColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.no,
                color: AppColor.whiteColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/*
*/
