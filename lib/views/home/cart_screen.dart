import 'package:lazygarden/controllers/home/cart_controller.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';
import 'package:lazygarden/utils/image_view.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../routes/routes_page.dart';
import '../../utils/all_imports.dart';
import '../../utils/cart_shimmer.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key}) {
    controller.isLoading.value = true;
    controller.getCartDetail();
  }

  final controller = Get.put(CartController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () =>
            controller.cartList.isEmpty
                ? SizedBox.shrink()
                : Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left text (Taxes + Shipping note)
                            Expanded(
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: AppString.taxesIncluded.tr,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    TextSpan(
                                      text: AppString.shipping.tr,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer:
                                          TapGestureRecognizer()
                                            ..onTap = () async {
                                              final url = Uri.parse(
                                                'https://lazygarden.shop/policies/shipping-policy',
                                              );
                                              if (await canLaunchUrl(url)) {
                                                await launchUrl(url);
                                              }
                                            },
                                    ),
                                    TextSpan(
                                      text: AppString.willBeCheckOut.tr,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  AppString.subTotal.tr,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "€${controller.cart.value?.cost?.checkoutChargeAmount.amount.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        AppButton(
                          text: AppString.checkOut,
                          onTap: () {
                            controller.onCheckoutTap();
                          },
                        ),
                      ],
                    ).paddingOnly(top: 20, bottom: 20),
                  ),
                ),
      ),
      appBar: commonAppBar(isLeading: true, title: AppString.cart),
      body: Obx(() {
        if (controller.isLoading.value) {
          return ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) => const CartItemShimmer(),
          );
        } else if (controller.cartList.isEmpty) {
          return AppEmptyWidget(text: AppString.noCartFound);
        } else {
          return SingleChildScrollView(
            child: Center(
              child: Column(
                children: [cartProductList()],
              ).paddingSymmetric(horizontal: 20),
            ),
          );
        }
      }),
    );
  }

  Widget cartProductList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: controller.cartList.length,
      itemBuilder: (context, index) {
        final product = controller.cartList[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImageView.rect(
                image: product?.merchandise?.image?.originalSrc ?? "",
                height: 80,
                width: 80,
                fit: BoxFit.contain,
              ),

              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: product?.merchandise?.product?.title ?? "",
                      textSize: 15,
                      fontWeight: FontWeight.w600,
                      maxLines: 2,
                    ),
                    SizedBox(height: 4),
                    AppText(
                      text: product?.merchandise?.title ?? "",
                      textSize: 14,
                      color: Colors.grey[600],
                    ),

                    SizedBox(height: 8),
                    AppText(
                      text:
                          '€${product?.cost?.subtotalAmount.amount.toStringAsFixed(2)}',
                      textSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed:
                            () => controller.decrementQuantity(
                              product?.quantity,
                              product?.id,
                              product?.merchandise?.id,
                            ),
                        icon: Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        product?.quantity.toString() ?? "0",
                        style: TextStyle(fontSize: 16),
                      ),
                      IconButton(
                        onPressed:
                            () => controller.incrementQuantity(
                              product?.quantity,
                              product?.id,
                              product?.merchandise?.id,
                              product?.merchandise?.quantityAvailable,
                            ),
                        icon: Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          controller.removeItems(product?.id ?? "");
                        },
                        child: AppText(
                          text: AppString.remove,
                          color: AppColor.blackColor,
                          underline: true,
                          underlineColor: AppColor.blackColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed(
                            AppRoutes.productDetail,
                            arguments: {
                              "productId": product?.merchandise?.product?.id,
                              "cartId": product?.id,
                              "quantity": product?.quantity,
                              "type": 1,
                            },
                          );
                        },
                        child: AppText(
                          text: "Change\nVariant",
                          color: AppColor.blackColor,
                          textAlign: TextAlign.center,
                          underline: true,
                          underlineColor: AppColor.blackColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
