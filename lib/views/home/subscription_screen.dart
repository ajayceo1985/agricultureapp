import 'dart:developer';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:readmore/readmore.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../controllers/home/subscription_controller.dart';
import '../../generated/assets.dart';
import '../../utils/in_app_services.dart';

class SubscriptionScreen extends StatefulWidget {
  SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final controller = Get.put(SubscriptionController());
  @override
  void initState() {
    super.initState();
    log("SubscriptionPlan: initState called");
    InAppPurchaseHelper.initialize(
      onPurchaseUpdated: (List<PurchaseDetails> purchaseDetailsList) async {
        debugPrint(
          "purchaseDetailsList ${purchaseDetailsList.map(((ele) => ele.productID))}",
        );
        debugPrint(
          "pendingCompletePurchase ${purchaseDetailsList.map(((ele) => ele.pendingCompletePurchase))}",
        );
        debugPrint(
          "purchaseID ${purchaseDetailsList.map(((ele) => ele.purchaseID))}",
        );

        var result = await InAppPurchaseHelper.handlePurchaseUpdates(
          purchaseDetailsList,
        );
        log("result  --- $result");
        if (result == true) {
          if (controller.selectedPackage.value == "") {
            return;
          } else {
            controller.subscriptionApi(
              productId: controller.selectedPackage.value,
              subscriptionPrice: controller.selectedPrice.value,
            );
          }
        }
      },
      onError: (error) {
        log(
          'SubscriptionPlan: Error during InAppPurchaseHelper initialization: $error',
        );
      },
    ).then((_) {
      log(
        "SubscriptionPlan: InAppPurchaseHelper initialized. Products length: ${InAppPurchaseHelper.products.length}, Error: ${InAppPurchaseHelper.queryProductError.value}",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imagesSubscriptionBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: commonAppBar(isLeading: true, title: AppString.premiumPlan),
        body: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => AppButton(
                        text: "Monthly",
                        onTap: () {
                          controller.selectedIndex.value = -1;
                          controller.filterType.value = 'month';
                        },
                        buttonColor:
                            controller.filterType.value == 'month'
                                ? AppColor.themeColor
                                : AppColor.whiteColor,
                        textColor:
                            controller.filterType.value == 'month'
                                ? AppColor.whiteColor
                                : AppColor.blackColor,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Obx(
                      () => AppButton(
                        text: "Yearly",
                        onTap: () {
                          controller.selectedIndex.value = -1;
                          controller.filterType.value = 'year';
                        },
                        buttonColor:
                            controller.filterType.value == 'year'
                                ? AppColor.themeColor
                                : AppColor.whiteColor,
                        textColor:
                            controller.filterType.value == 'year'
                                ? AppColor.whiteColor
                                : AppColor.blackColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              dataList(),
              SizedBox(height: 20),
              AppButton(
                text: AppString.buyNow,
                onTap: () {
                  if (controller.selectedIndex.value == -1) {
                    Utils.showErrorDialog(
                      AppString.pleaseSelectSubscriptionPackage,
                    );
                    return;
                  }
                  InAppPurchaseHelper.buyNonConsumable(
                    productId: controller.selectedPackage.value,
                  );
                },
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20.0,
                  right: 20,
                  bottom: 10,
                ),
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      height: 1.2,
                    ),
                    children: [
                      TextSpan(text: AppString.byUsingLazyGarden.tr),
                      TextSpan(
                        text: AppString.privacyPolicy.tr,
                        style: const TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () async {
                                final url = Uri.parse(
                                  'https://app.lazygarden.net/admin/privacyPolicyPage',
                                );
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                      ),
                      const TextSpan(text: ' & '),
                      TextSpan(
                        text: AppString.termsAndCondition.tr,
                        style: const TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer:
                            TapGestureRecognizer()
                              ..onTap = () async {
                                final url = Uri.parse(
                                  'https://app.lazygarden.net/admin/termsPage',
                                );
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                      ),
                      TextSpan(text: AppString.allUserSubscriptionString.tr),
                    ],
                  ),
                ),
              ),
            ],
          ).paddingOnly(left: 20, right: 20, bottom: 20),
        ),
      ),
    );
  }

  Widget dataList() {
    return Obx(() {
      if (!InAppPurchaseHelper.isAvailable.value) {
        return const Center(
          child: Text('In-app purchases are not available on this device.'),
        );
      }

      if (InAppPurchaseHelper.products.isEmpty &&
          InAppPurchaseHelper.queryProductError.isEmpty &&
          controller.subscriptionList.isEmpty) {
        return Expanded(
          child: ListView.separated(
            physics: ClampingScrollPhysics(),
            itemCount: 10, // Show 10 shimmer items while loading
            itemBuilder: (context, index) {
              return buildShimmer();
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: 20);
            },
          ),
        );
      }

      if (InAppPurchaseHelper.queryProductError.isNotEmpty) {
        return Center(
          child: Text(
            'Error fetching products: ${InAppPurchaseHelper.queryProductError}',
          ),
        );
      }
      var filteredProducts =
          InAppPurchaseHelper.products.where((product) {
            if (controller.filterType.value == 'year') {
              return product.id.contains('yearly');
            } else {
              return !product.id.contains('yearly');
            }
          }).toList();
      filteredProducts.sort((a, b) {
        const priorityIds = ['allfeatures_monthly', 'allfeatures_yearly'];

        bool aIsPriority = priorityIds.any((id) => a.id.contains(id));
        bool bIsPriority = priorityIds.any((id) => b.id.contains(id));
        if (aIsPriority && !bIsPriority) return -1;
        if (!aIsPriority && bIsPriority) return 1;
        return 0;
      });
      return Expanded(
        child: ListView.separated(
          physics: ClampingScrollPhysics(),

          itemBuilder: (context, index) {
            return subscriptionContainer(index, filteredProducts);
          },
          separatorBuilder: (context, index) {
            return SizedBox(height: 20);
          },
          itemCount: filteredProducts.length,
        ),
      );
    });
  }

  Widget subscriptionContainer(
    int index,
    List<ProductDetails> filteredProducts,
  ) {
    return Obx(
      () => GestureDetector(
        onTap: () {
          var userProductId = DbHelper().getUserModel()?.productId;
          var selectedProductId = filteredProducts[index].id ?? "";
          if (userProductId == selectedProductId) {
            return;
          }
          if (userProductId == "allfeatures_yearly") {
            Utils.showErrorDialog(AppString.youAlreadyHavePlan);
            return;
          }
          if (userProductId.toString().contains("yearly") &&
              !selectedProductId.contains("yearly")) {
            Utils.showErrorDialog(AppString.youAlreadyHavePlanMonthly);
            return;
          }

          if (userProductId == "allfeatures_monthly" &&
              selectedProductId != "allfeatures_yearly") {
            Utils.showErrorDialog(AppString.youAlreadyHavePlanFeature);
            return;
          }

          controller.selectedIndex.value = index;
          controller.selectedPackage.value = filteredProducts[index].id ?? "";
          controller.selectedPrice.value =
              filteredProducts[index].price.toString() ?? "";
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    offset: const Offset(0, 3),
                    blurRadius: 6,
                  ),
                ],
                border: Border.all(
                  color:
                      filteredProducts[index].id == "allfeatures_monthly" ||
                              filteredProducts[index].id == "allfeatures_yearly"
                          ? Colors.black
                          : Colors.transparent,
                ),
                borderRadius: BorderRadius.circular(14),
                color:
                    controller.selectedIndex.value == index
                        ? AppColor.themeColor
                        : AppColor.whiteColor,
              ),
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: AppText(
                                text: filteredProducts[index].title ?? "",
                                textSize: 14,
                                maxLines: 1,
                                fontWeight: AppTextWeight.semiBoldText,
                                color:
                                    controller.selectedIndex.value == index
                                        ? AppColor.whiteColor
                                        : AppColor.blackColor,
                              ),
                            ),
                            const SizedBox(width: 10),
                            DbHelper().getUserModel()?.productId ==
                                    filteredProducts[index].id
                                ? AppText(
                                  text: "Active",
                                  color: AppColor.themeColor,
                                  fontWeight: FontWeight.bold,
                                )
                                : const SizedBox.shrink(),
                          ],
                        ),

                        const SizedBox(height: 4),
                        Row(
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text:
                                        filteredProducts[index].price
                                            .toString(),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          controller.selectedIndex.value ==
                                                  index
                                              ? AppColor.whiteColor
                                              : AppColor.blackColor,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        filteredProducts[index].id.contains(
                                              "yearly",
                                            )
                                            ? " / ${AppString.year.tr}"
                                            : " / ${AppString.month.tr}",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color:
                                          controller.selectedIndex.value ==
                                                  index
                                              ? AppColor.whiteColor
                                              : AppColor.blackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        ReadMoreText(
                          filteredProducts[index].description.toString(),
                          trimLines: 2,
                          colorClickableText:
                              controller.selectedIndex.value == index
                                  ? AppColor.whiteColor
                                  : AppColor.themeColor,
                          trimMode: TrimMode.Line,
                          trimCollapsedText: 'See more information',
                          trimExpandedText: ' See Less',
                          moreStyle: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color:
                                controller.selectedIndex.value == index
                                    ? AppColor.whiteColor
                                    : AppColor.themeColor,
                            decoration: TextDecoration.underline,
                          ),
                          lessStyle: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color:
                                controller.selectedIndex.value == index
                                    ? AppColor.whiteColor
                                    : AppColor.themeColor,
                            decoration: TextDecoration.underline,
                          ),
                          style: TextStyle(
                            fontSize: 11,
                            color:
                                controller.selectedIndex.value == index
                                    ? AppColor.whiteColor
                                    : AppColor.blackColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.check_circle,
                    color:
                        controller.selectedIndex.value == index
                            ? AppColor.whiteColor
                            : Colors.transparent,
                    size: 30,
                  ),
                ],
              ),
            ),

            filteredProducts[index].id == "allfeatures_monthly" ||
                    filteredProducts[index].id == "allfeatures_yearly"
                ? Positioned(
                  top: 70,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.themeColor,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 4,
                          offset: const Offset(1, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      "-20% ${AppString.discount.tr}",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(1),
              offset: Offset(0, 3),
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(width: 150, height: 15, color: Colors.white),
                  SizedBox(height: 10),
                  Container(width: 100, height: 10, color: Colors.white),
                  SizedBox(height: 10),
                  Container(width: 200, height: 12, color: Colors.white),
                ],
              ),
            ),
            SizedBox(width: 10),
            CircleAvatar(radius: 20, backgroundColor: Colors.white),
          ],
        ),
      ),
    );
  }
}
