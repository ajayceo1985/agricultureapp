import 'package:lazygarden/controllers/home/product_controller.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/image_view.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shopify_flutter/models/src/product/product.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../controllers/home/home_controller.dart';
import '../../utils/app_empty_widget.dart';
import '../../utils/db_helper.dart';

class ProductsScreen extends StatelessWidget {
  Map<String, dynamic>? productData;
  ProductsScreen({super.key, this.productData}) {
    print("product id${productData?['id']}");
    controller.fetchProductsByCollectionId(productData?['id'] ?? "");
  }
  final controller = Get.put(ProductController());
  @override
  Widget build(BuildContext context) {
    controller.cartFinalValue.value = DbHelper().getCartValue() ?? 0;

    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        title: productData?['title'],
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
                        : controller.productList.isEmpty
                        ? AppEmptyWidget(text: AppString.noProductFound)
                        : GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                mainAxisExtent: Get.height * 0.38,
                              ),
                          itemCount: controller.productList.length,
                          itemBuilder: (context, index) {
                            final item = controller.productList[index];
                            return productCard(item);
                          },
                        ),
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 20),
      ),
    );
  }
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

Widget productCard(Product item) {
  final PageController pageController = PageController();
  return GestureDetector(
    onTap: () {
      Get.toNamed(
        AppRoutes.productDetail,
        arguments: {"productId": item.id, "type": 0},
      );
    },
    child: Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: SizedBox(
              height: 180,
              child: PageView.builder(
                controller: pageController,
                itemCount: item.images.length,
                itemBuilder: (context, index) {
                  var images = item.images[index];
                  return ImageView.rect(
                    image: images.originalSrc,
                    fit: BoxFit.contain,
                  ); /*Image.network(
                        widget.imageUrls[index],
                        fit: BoxFit.cover,
                      );*/
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: SmoothPageIndicator(
                controller: pageController,
                count: item.images.length,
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  item.title ?? "",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      "€${item.productVariants[0].price.amount.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (item.productVariants[0].compareAtPrice != null &&
                        item.productVariants[0].compareAtPrice?.amount !=
                            item.productVariants[0].price.amount)
                      Text(
                        "€${item.productVariants[0].compareAtPrice?.amount.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
