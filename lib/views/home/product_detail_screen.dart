import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:lazygarden/controllers/home/home_controller.dart';
import 'package:lazygarden/controllers/home/product_detail_controller.dart';
import 'package:lazygarden/utils/product_detail_shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../controllers/home/cart_controller.dart';
import '../../routes/routes_page.dart';
import '../../utils/all_imports.dart';
import '../../utils/db_helper.dart';
import '../../utils/image_view.dart';
import '../../utils/photo_page_view.dart';

class ProductDetail extends StatelessWidget {
  Map<String, dynamic>? detail;
  ProductDetail({super.key, this.detail}) {
    controller.quantity.value = detail?['quantity'] ?? 1;
    controller.showProductDetails(detail?['productId'] ?? "");
  }
  final controller = Get.put(ProductDetailController());
  @override
  Widget build(BuildContext context) {
    controller.cartFinalValue.value = DbHelper().getCartValue() ?? 0;

    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        actions: [
          Obx(
            () => GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.cartScreen);
              },
              child: Center(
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
      body: Obx(
        () =>
            controller.isLoading.value
                ? ProductDetailShimmer()
                : controller.selectProduct.value == null
                ? SizedBox.shrink()
                : SingleChildScrollView(
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 300,
                          child: PageView.builder(
                            controller: controller.pageController,
                            itemCount:
                                controller.selectProduct.value?.images.length,
                            itemBuilder: (context, index) {
                              var images =
                                  controller.selectProduct.value?.images[index];
                              return GestureDetector(
                                onTap: () {
                                  Get.to(
                                    PhotoViewPage(
                                      url: images?.originalSrc ?? "",
                                    ),
                                  );
                                },
                                child: ImageView.rect(
                                  image: images?.originalSrc ?? "",
                                  fit: BoxFit.contain,
                                ),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Center(
                            child: SmoothPageIndicator(
                              controller: controller.pageController,
                              count:
                                  controller
                                      .selectProduct
                                      .value
                                      ?.images
                                      .length ??
                                  0,
                              effect: ExpandingDotsEffect(
                                activeDotColor: Colors.green,
                                dotColor: Colors.black.withOpacity(0.3),
                                dotHeight: 6,
                                dotWidth: 11,
                                expansionFactor: 2.1,
                                spacing: 4,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        AppText(
                          text: controller.selectProduct.value?.vendor ?? "",
                        ),
                        SizedBox(height: 8),
                        AppText(
                          text: controller.selectProduct.value?.title ?? "",
                          textSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(height: 10),
                        controller.productVariant.isEmpty
                            ? SizedBox.shrink()
                            : productPrice(),
                        SizedBox(height: 20),
                        controller
                                    .productVariant[controller
                                        .selectedProductWeight
                                        .value]
                                    .quantityAvailable ==
                                0
                            ? SizedBox.shrink()
                            : productDetailButton(),
                        controller
                                    .productVariant[controller
                                        .selectedProductWeight
                                        .value]
                                    .quantityAvailable ==
                                0
                            ? SizedBox.shrink()
                            : SizedBox(height: 20),
                        HtmlWidget(
                          controller.selectProduct.value?.descriptionHtml ?? "",
                          textStyle: TextStyle(
                            color: Colors.black.withValues(alpha: 0.8),
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ).paddingSymmetric(horizontal: 20),
                  ),
                ),
      ),
    );
  }

  Widget productDetailButton() {
    return detail?['type'] == 1
        ? AppButton(
          height: 48,
          borderRadius: 100,
          text: "Proceed",
          onTap: () async {
            print(controller.quantity.value);
            controller.quantity.value = detail?['quantity'] ?? 1;
            await controller.removeItems(detail?['cartId']);
            await controller.addProductToCart(
              controller
                  .productVariant[controller.selectedProductWeight.value]
                  .id,
              controller.quantity.value,
            );
            await Get.find<CartController>().getCartDetail();
          },
        )
        : Row(
          children: [
            Container(
              height: 48,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 20),
                    onPressed: () {
                      if (controller.quantity > 1) {
                        controller.quantity--;
                      }
                    },
                  ),
                  Text(
                    controller.quantity.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.green.shade900,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 20),
                    onPressed: () {
                      if (controller.quantity <
                          controller
                              .productVariant[controller
                                  .selectedProductWeight
                                  .value]
                              .quantityAvailable) {
                        controller.quantity++;
                      }
                    },
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: AppButton(
                height: 48,
                borderRadius: 100,
                text: AppString.addToCart,
                onTap: () {
                  controller.addProductToCart(
                    controller
                        .productVariant[controller.selectedProductWeight.value]
                        .id,
                    controller.quantity.value,
                  );
                },
              ),
            ),
          ],
        );
  }

  Widget productPrice() {
    return Column(
      children: [
        controller
                .productVariant[controller.selectedProductWeight.value]
                .selectedOptions!
                .isEmpty
            ? SizedBox.shrink()
            : Row(
              children: [
                AppText(
                  text:
                      "${controller.productVariant[controller.selectedProductWeight.value].selectedOptions?[0].name ?? ""}: ",
                ),
                Expanded(
                  child: AppText(
                    text:
                        controller
                            .productVariant[controller
                                .selectedProductWeight
                                .value]
                            .title ??
                        "",
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
        SizedBox(height: 5),
        Row(
          children: [
            AppText(
              text:
                  "€${controller.productVariant[controller.selectedProductWeight.value].price.amount.toStringAsFixed(2)}",
              textSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColor.redColor,
            ),
            const SizedBox(width: 8),
            if (controller
                        .productVariant[controller.selectedProductWeight.value]
                        .compareAtPrice !=
                    null &&
                controller
                        .productVariant[controller.selectedProductWeight.value]
                        .compareAtPrice
                        ?.amount !=
                    controller
                        .productVariant[controller.selectedProductWeight.value]
                        .price
                        .amount)
              AppText(
                text:
                    "€${controller.productVariant[controller.selectedProductWeight.value].compareAtPrice?.amount.toStringAsFixed(2)}",
                textSize: 14,
                color: Colors.grey,
              ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 45,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.productVariant.length,
            itemBuilder: (context, index) {
              var data = controller.productVariant[index];
              final isSelected =
                  controller.selectedProductWeight.value == index;
              final isOutOfStock = data.quantityAvailable == 0;
              return GestureDetector(
                onTap: () {
                  if (!isOutOfStock) {
                    controller.selectedProductWeight.value = index;
                    controller.quantity.value = 1;
                  }
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color:
                          isOutOfStock
                              ? AppColor.greyColor
                              : isSelected
                              ? Colors.green.shade900
                              : Colors.grey.shade400,
                      width: 1.5,
                    ),
                    boxShadow:
                        isSelected
                            ? [
                              BoxShadow(
                                color: Colors.green.shade900.withOpacity(0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ]
                            : [],
                  ),
                  child: Center(
                    child: AppText(
                      text: data.title ?? "",
                      textSize: 14,
                      fontWeight: FontWeight.w500,
                      color:
                          isOutOfStock
                              ? AppColor.greyColor
                              : Colors.green.shade900,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
