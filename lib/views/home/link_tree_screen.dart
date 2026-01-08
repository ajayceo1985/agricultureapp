import 'dart:io';
import 'package:lazygarden/controllers/home/home_controller.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/db_helper.dart';
import 'package:lazygarden/utils/image_view.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shopify_flutter/models/src/collection/collection.dart';

import '../../utils/app_empty_widget.dart';

class LinkTreeScreen extends StatelessWidget {
  LinkTreeScreen({super.key}) {
    controller.fetchAllCollection();
  }
  final controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.cartFinalValue.value = DbHelper().getCartValue() ?? 0;
    });


    return Scaffold(
      appBar: commonAppBar(
        isLeading: false,
        title: "LazyGarden.shop",
        actions: [
          GestureDetector(
            onTap: () {
              Get.toNamed(AppRoutes.cartScreen);
            },
            child: Obx(
              () => Center(
                child:
                    controller.cartFinalValue.value == 0
                        ? Icon(
                          Icons.shopping_cart_outlined,
                          color: AppColor.themeColor,
                        )
                        : Badge(
                          label: AppText(
                            text: "${controller.cartFinalValue.value}",
                            textSize: 10,
                            color: AppColor.whiteColor,
                          ),
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            color: AppColor.themeColor,
                          ),
                        ),
              ),
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /* SizedBox(height: 40),
            shopButton(),
            Expanded(child: Image.asset(Assets.imagesLinkTreeImage)),*/
            Obx(
              () => Expanded(
                child:
                    controller.isLoading.value
                        ? GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.75,
                              ),
                          itemCount: 6,
                          itemBuilder:
                              (context, index) => collectionCardShimmer(),
                        )
                        : controller.collectionList.isEmpty
                        ? AppEmptyWidget(text: AppString.noCollectionFound)
                        : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.75,
                              ),
                          itemCount: controller.collectionList.length,
                          itemBuilder: (context, index) {
                            final item = controller.collectionList[index];
                            return collectionCard(item);
                          },
                        ),
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 20),
      ),
    );
  }

  Widget collectionCardShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image placeholder
            Expanded(flex: 3, child: Container(color: Colors.grey[300])),

            // Text placeholder
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 16, width: 80, color: Colors.grey[300]),
                    const SizedBox(height: 6),
                    Container(height: 14, width: 120, color: Colors.grey[300]),
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget shopButton() {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Column(
          children: [
            GestureDetector(
              onTap: () async {
                if (Platform.isIOS) {
                  await controller.requestTrackingPermission();
                }
                // controller.getLink();
              },
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.themeColor),
                ),
                child: Center(
                  child: AppText(
                    text: AppString.shop,
                    textSize: 16,
                    fontWeight: AppTextWeight.mediumText,
                  ),
                ),
              ),
            ),
          ],
        ),
        Image.asset(
          Assets.iconsBasketIcon,
          height: 30,
        ).paddingSymmetric(horizontal: 20),
      ],
    );
  }

  Widget collectionCard(Collection item) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          AppRoutes.productsScreen,
          arguments: {"id": item.id, "title": item.title},
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3,
              child: ImageView.rect(
                image: item.image?.originalSrc ?? "",
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: item.title ?? "",
                      textSize: 14,
                      fontWeight: FontWeight.bold,
                    ),

                    /* Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),*/
                    const Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(
                        Icons.arrow_forward,
                        color: Colors.green[800],
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
