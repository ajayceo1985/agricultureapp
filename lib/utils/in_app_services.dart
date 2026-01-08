import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'app_utils.dart';

/*final kProductIds = {
          'allfeatures_monthly',
          'lazygarden_water',
          'fertilizer_monthly',
          'allfeatures_yearly',
          'water_yearly',
          'fertilizer_yearly',
        };*/
final kProductIds =
    Platform.isAndroid
        ? {
          'allfeatures_monthly',
          'lazygarden_water',
          'fertilizer_monthly',
          'allfeatures_yearly',
          'water_yearly',
          'fertilizer_yearly',
        }
        : {'allfeatures_monthly', 'allfeatures_yearly'};

class InAppPurchaseHelper {
  static final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  static StreamSubscription<List<PurchaseDetails>>? _subscription;
  static final RxList<ProductDetails> products = <ProductDetails>[].obs;
  static final RxList<PurchaseDetails> purchases = <PurchaseDetails>[].obs;
  static final RxBool isAvailable = false.obs;
  static final RxBool purchasePending = false.obs;
  static final RxString queryProductError = RxString("");

  static Future<void> initialize({
    required void Function(List<PurchaseDetails>) onPurchaseUpdated,
    void Function(Object)? onError,
  }) async {
    log('InAppPurchaseHelper: Initializing...');
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        _inAppPurchase.purchaseStream;
    _subscription = purchaseUpdated.listen(
      onPurchaseUpdated,
      onDone: () {
        _subscription?.cancel();
        log('InAppPurchaseHelper: Purchase stream done.');
      },
      onError: onError,
    );

    log('InAppPurchaseHelper: Checking availability...');
    isAvailable.value = await _inAppPurchase.isAvailable();
    log('InAppPurchaseHelper: isAvailable = ${isAvailable.value}');

    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          _inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
      log('InAppPurchaseHelper: iOS delegate set.');
    }

    log('InAppPurchaseHelper: Querying product details: $kProductIds');
    final ProductDetailsResponse productDetailResponse = await _inAppPurchase
        .queryProductDetails(kProductIds);
    log(
      'InAppPurchaseHelper: Querying product details: ${productDetailResponse.productDetails.length}',
    );
    log(
      'InAppPurchaseHelper: Querying notFoundIDs: ${productDetailResponse.notFoundIDs}',
    );
    log(
      'InAppPurchaseHelper: Querying product details error: ${productDetailResponse.error?.message ?? ""}',
    );

    if (productDetailResponse.error != null) {
      queryProductError.value = productDetailResponse.error?.message ?? "";
      products.value = productDetailResponse.productDetails;
      log(
        'InAppPurchaseHelper: Error querying products: ${queryProductError.value}',
      );
      log(
        'InAppPurchaseHelper: Retrieved ${products.length} products despite error.',
      );
      return;
    }

    products.value = productDetailResponse.productDetails;
    if (products.isNotEmpty) {
      products.sort((a, b) {
        double priceA = a.rawPrice;
        double priceB = b.rawPrice;

        return priceA.compareTo(priceB);
      });
    }

    log(
      'InAppPurchaseHelper: Successfully retrieved ${products.length} products.',
    );

    debugPrint("pendingInCurrent========>${purchases.map((ele) => ele.error)}");
  }

  static Future<bool> buyConsumable({
    required String productId,
    bool autoConsume = true,
  }) async {
    final ProductDetails? productDetails = products.firstWhereOrNull(
      (p) => p.id == productId,
    );
    if (productDetails == null) {
      debugPrint('❌ Product $productId not found');
      return false;
    }

    // Check for pending purchase for same product in the current purchases list
    final pendingInCurrent = purchases.any(
      (p) => p.productID == productId && p.pendingCompletePurchase == true,
    );

    if (pendingInCurrent) {
      Utils.hideLoading();
      debugPrint(
        '⚠️ Pending purchase for $productId in current list. Completing it...',
      );
      final pendingPurchase = purchases.firstWhere(
        (p) => p.productID == productId && p.pendingCompletePurchase == true,
      );
      var response = await completePurchase(pendingPurchase);
      return response;
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );

    try {
      purchasePending.value = true;

      if (Platform.isAndroid) {
        await _inAppPurchase.buyConsumable(
          purchaseParam: purchaseParam,
          autoConsume: autoConsume,
        );
      } else {
        // On iOS, consumables are manually finished
        await _inAppPurchase.buyConsumable(
          purchaseParam: purchaseParam,
          autoConsume: false,
        );
      }
      //var response = await subscriptionBuyApi(getPlanType(productDetails.id));
      return true;
    } catch (e) {
      debugPrint('❌ Error buying $productId: $e');
      purchasePending.value = false;
      return false;
    }
  }

  static Future<void> onPurchaseComplete(
    PurchaseDetails purchaseDetails,
  ) async {
    final String receiptData =
        purchaseDetails.verificationData.serverVerificationData;
    log('Receipt Data-------------->: $receiptData');
  }

  static Future<bool> buyNonConsumable({required String productId}) async {
    Utils.showLoading();
    final productDetails = products.firstWhereOrNull((p) => p.id == productId);

    if (productDetails == null) {
      debugPrint('❌ Product $productId not found.');
      Utils.hideLoading();
      return false;
    }

    // Refresh logic: Check from the latest stream purchase updates
    final pendingPurchase = purchases.firstWhereOrNull(
      (p) => p.productID == productId && p.pendingCompletePurchase,
    );

    if (pendingPurchase != null) {
      debugPrint('⏳ Completing pending purchase for $productId...');
      Utils.showLoading();
      var response = await completePurchase(pendingPurchase);
      return response;
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );

    try {
      purchasePending.value = true;
      await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
      // var response = await subscriptionBuyApi(getPlanType(productDetails.id));
      return true;
    } catch (e) {
      Utils.hideLoading();
      debugPrint('❌ Error buying $productId: $e');

      purchasePending.value = false;
      return false;
    }
  }

  static Future<void> restorePurchases() async {
    Utils.showLoading();
    try {
      purchasePending.value = true;
      await _inAppPurchase.restorePurchases();
      log("✅ Restore purchases request sent to the store.");
    } catch (e, stack) {
      debugPrint('❌ Error restoring purchases: $e');
      debugPrintStack(stackTrace: stack);
    } finally {
      purchasePending.value = false;
      Utils.hideLoading();
    }
  }

  static Future<bool> handlePurchaseUpdates(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    var handled = false;

    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      debugPrint("purchaseDetails.status =====> ${purchaseDetails.status}");

      switch (purchaseDetails.status) {
        case PurchaseStatus.pending:
          log('🕒 Purchase pending: ${purchaseDetails.productID}');
          purchasePending.value = true;
          break;

        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
         
          break;

        case PurchaseStatus.error:
          log('❌ Purchase error: ${purchaseDetails.error}');
          if (purchaseDetails.pendingCompletePurchase) {
            await completePurchase(purchaseDetails);
          }
          purchasePending.value = false;
          Utils.hideLoading();
          handled = false;
          break;

        case PurchaseStatus.canceled:
          Utils.hideLoading();
          log('⚠️ Purchase canceled: ${purchaseDetails.productID}');
          if (purchaseDetails.pendingCompletePurchase) {
            await completePurchase(purchaseDetails);
          }
          purchasePending.value = false;
          Utils.hideLoading();
          handled = false;
          break;
      }

      /// Update local list (avoid duplicates)
      purchases.removeWhere((p) => p.purchaseID == purchaseDetails.purchaseID);
      purchases.add(purchaseDetails);
    }

    return handled;
  }

  static Future<bool> completePurchase(PurchaseDetails purchaseDetails) async {
    try {
      if (purchaseDetails.pendingCompletePurchase &&
          (purchaseDetails.status == PurchaseStatus.purchased ||
              purchaseDetails.status == PurchaseStatus.restored)) {
        await _inAppPurchase.completePurchase(purchaseDetails);
        Utils.hideLoading();
        debugPrint(
          '📦 Purchase delivered and completed: ${purchaseDetails.productID}',
        );
      } else {
        Utils.hideLoading();
        debugPrint(
          '⚠️ Skipping completePurchase for ${purchaseDetails.productID} '
          'because status=${purchaseDetails.status}',
        );
        return false;
      }

      // Update the local purchases list
      purchases.removeWhere((p) => p.purchaseID == purchaseDetails.purchaseID);
      purchases.add(purchaseDetails);

      debugPrint('✅ Purchase completed: ${purchaseDetails.productID}');
      Utils.hideLoading();
      return true;
    } catch (e) {
      Utils.hideLoading();
      debugPrint(
        '❌ Failed to complete purchase for ${purchaseDetails.productID}: $e',
      );
      return false;
    }
  }

  static void dispose() {
    _subscription?.cancel();
    if (Platform.isIOS) {
      final iosAddition =
          _inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      iosAddition.setDelegate(null);
    }
  }
}

class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
    SKPaymentTransactionWrapper transaction,
    SKStorefrontWrapper storefront,
  ) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}

extension FirstWhereOrNullExtension<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E) test) {
    for (final element in this) {
      if (test(element)) {
        return element;
      }
    }
    return null;
  }
}

/*
import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'package:lazygarden/controllers/home/subscription_controller.dart';

import 'app_utils.dart';

List<String> kProductIds =['lazy_get', 'lazygarden_water'];

class InAppPurchaseHelper {
  static final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  static StreamSubscription<List<PurchaseDetails>>? _subscription;

  // 🔁 Reactive variables
  static final RxList<ProductDetails> products = <ProductDetails>[].obs;
  static final RxList<PurchaseDetails> purchases = <PurchaseDetails>[].obs;
  static final RxBool isAvailable = false.obs;
  static final RxBool purchasePending = false.obs;
  static final RxString queryProductError = RxString("");

  static Future<void> initialize({
    required void Function(List<PurchaseDetails>) onPurchaseUpdated,
    void Function(Object)? onError,
  }) async {
    log('InAppPurchaseHelper: Initializing...');
    final Stream<List<PurchaseDetails>> purchaseUpdated =
        _inAppPurchase.purchaseStream;
    _subscription = purchaseUpdated.listen(
      onPurchaseUpdated,
      onDone: () {
        _subscription?.cancel();
        log('InAppPurchaseHelper: Purchase stream done.');
      },
      onError: onError,
    );

    log('InAppPurchaseHelper: Checking availability...');
    isAvailable.value = await _inAppPurchase.isAvailable();
    log('InAppPurchaseHelper: isAvailable = ${isAvailable.value}');

    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          _inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
      log('InAppPurchaseHelper: iOS delegate set.');
    }

    log('InAppPurchaseHelper: Querying product details: $kProductIds');
    final ProductDetailsResponse productDetailResponse = await _inAppPurchase
        .queryProductDetails(kProductIds.toSet());

    if (productDetailResponse.error != null) {
      queryProductError.value = productDetailResponse.error!.message;
      products.value = productDetailResponse.productDetails;
      log(
        'InAppPurchaseHelper: Error querying products: ${queryProductError.value}',
      );
      log(
        'InAppPurchaseHelper: Retrieved ${products.length} products despite error.',
      );
      return;
    }

    products.value = productDetailResponse.productDetails;
    if (products.isNotEmpty) {
      products.sort((a, b) {
        double priceA = a.rawPrice;
        double priceB = b.rawPrice;

        return priceA.compareTo(priceB);
      });
    }

    log(
      'InAppPurchaseHelper: Successfully retrieved ${products.length} products.',
    );
    debugPrint(
      "pendingInCurrent========>${purchases.map((ele) => ele.transactionDate)}",
    );
  }

  static Future<bool> buyConsumable({
    required String productId,
    bool autoConsume = true,
  }) async {
    final ProductDetails? productDetails = products.firstWhereOrNull(
      (p) => p.id == productId,
    );
    if (productDetails == null) {
      debugPrint('❌ Product $productId not found');
      return false;
    }

    // Check for pending purchase for same product in the current purchases list
    final pendingInCurrent = purchases.any(
      (p) => p.productID == productId && p.pendingCompletePurchase == true,
    );

    if (pendingInCurrent) {
      debugPrint(
        '⚠️ Pending purchase for $productId in current list. Completing it...',
      );
      final pendingPurchase = purchases.firstWhere(
        (p) => p.productID == productId && p.pendingCompletePurchase == true,
      );
      var response = await completePurchase(pendingPurchase);
      return response;
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );

    try {
      purchasePending.value = true;

      if (Platform.isAndroid) {
        await _inAppPurchase.buyConsumable(
          purchaseParam: purchaseParam,
          autoConsume: autoConsume,
        );
      } else {
        // On iOS, consumables are manually finished
        await _inAppPurchase.buyConsumable(
          purchaseParam: purchaseParam,
          autoConsume: false,
        );
      }
      //var response = await subscriptionBuyApi(getPlanType(productDetails.id));
      return true;
    } catch (e) {
      debugPrint('❌ Error buying $productId: $e');
      purchasePending.value = false;
      return false;
    }
  }

  // Function to handle the completed purchase
  static Future<void> onPurchaseComplete(
    PurchaseDetails purchaseDetails,
  ) async {
    // Get the receipt data
    final String receiptData =
        purchaseDetails.verificationData.localVerificationData;

    // Send receiptData to backend for validation
    log('Receipt Data-------------->: $receiptData');
    // Call your backend API here to validate receiptData

    // After successful validation, update UI or stat
  }

  static Future<bool> buyNonConsumable({
    required String productId,
    required String price,
  }) async {
    Utils.showLoading();
    final productDetails = products.firstWhereOrNull((p) => p.id == productId);

    if (productDetails == null) {
      debugPrint('❌ Product $productId not found.');
      Utils.hideLoading();
      return false;
    }

    // Refresh logic: Check from the latest stream purchase updates
    final pendingPurchase = purchases.firstWhereOrNull(
      (p) => p.productID == productId && p.pendingCompletePurchase,
    );

    if (pendingPurchase != null) {
      debugPrint('⏳ Completing pending purchase for $productId...');
      Utils.showLoading();
      var response = await completePurchase(pendingPurchase);
      return response;
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: productDetails,
    );

    try {
      purchasePending.value = true;
      var response = await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );
      Utils.hideLoading();
      // var response = await subscriptionBuyApi(getPlanType(productDetails.id));

      return true;
    } catch (e) {
      debugPrint('❌ Error buying $productId: $e');
      Utils.hideLoading();
      purchasePending.value = false;
      return false;
    }
  }

  static Future<bool> handlePurchaseUpdates(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    purchases.addAll(purchaseDetailsList); // Add new purchases to the list
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      debugPrint("purchaseDetails.status=========>${purchaseDetails.status}");
      switch (purchaseDetails.status) {
        case PurchaseStatus.pending:
          log('🕒 Purchase pending: ${purchaseDetails.productID}');
          purchasePending.value = true;
          return false;

        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          Utils.hideLoading();
          log('✅ Purchase complete or restored: ${purchaseDetails.productID}');
          final productDetails = products.firstWhereOrNull(
            (p) => p.id == purchaseDetails.productID,
          );
          if (productDetails != null) {
            _subscription?.cancel();
            await _inAppPurchase.completePurchase(purchaseDetails);
            purchases.removeWhere(
              (p) => p.purchaseID == purchaseDetails.purchaseID,
            );
            Utils.hideLoading();
          }

          return false;

        case PurchaseStatus.error:
          log('❌ Purchase error: ${purchaseDetails.error}');
          var response = await completePurchase(purchaseDetails);
          purchasePending.value = false;
          purchases.removeWhere(
            (p) => p.purchaseID == purchaseDetails.purchaseID,
          );

          Utils.hideLoading();
          log("purchase ----- error --- $response");
          return response;
          break;

        case PurchaseStatus.canceled:
          log('⚠️ Purchase canceled: ${purchaseDetails.productID}');
          var response = await completePurchase(purchaseDetails);
          purchasePending.value = false;
          Utils.hideLoading();
          purchases.removeWhere(
            (p) => p.purchaseID == purchaseDetails.purchaseID,
          );

          log("purchase ----- cancel --- $response");
          return false;
      }
    }
    return false;
  }

  static Future<bool> completePurchase(PurchaseDetails purchaseDetails) async {
    try {
      if (purchaseDetails.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchaseDetails);
        Utils.hideLoading();
        debugPrint(
          '📦 Purchase delivered and completed: ${purchaseDetails.productID}',
        );
      } else {
        await _inAppPurchase.completePurchase(purchaseDetails);
        purchases.removeWhere(
          (p) => p.purchaseID == purchaseDetails.purchaseID,
        );

        Utils.hideLoading();
      }
      debugPrint('✅ Purchase completed: ${purchaseDetails.productID}');
      // Update the local purchases list after completion
      purchases.removeWhere((p) => p.purchaseID == purchaseDetails.purchaseID);
      purchases.add(purchaseDetails);
      return true;
    } catch (e) {
      Utils.hideLoading();
      debugPrint(
        '❌ Failed to complete purchase for ${purchaseDetails.productID}: $e',
      );
      return false;
    }
  }

  static Future<void> promptForPurchase() async {
    const String subscriptionProductId = 'lazygarden_getIt';
    final InAppPurchase iap = InAppPurchase.instance;
    final ProductDetailsResponse response = await iap.queryProductDetails({
      subscriptionProductId,
    });
    if (response.notFoundIDs.isEmpty) {
      final ProductDetails product = response.productDetails.first;
      await iap.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product),
      );
    } else {
      print('Product not found!');
    }
  }

  static void dispose() {
    _subscription?.cancel();
    if (Platform.isIOS) {
      final iosAddition =
          _inAppPurchase
              .getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      iosAddition.setDelegate(null);
    }
  }
}

/// Example implementation of the
/// [`SKPaymentQueueDelegate`](https://developer.apple.com/documentation/storekit/skpaymentqueuedelegate?language=objc).
///
/// The payment queue delegate can be implementated to provide information
/// needed to complete transactions.

class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
    SKPaymentTransactionWrapper transaction,
    SKStorefrontWrapper storefront,
  ) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}

// Extension method for FirstWhereOrNull (if you don't have it)

extension FirstWhereOrNullExtension<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E) test) {
    for (final element in this) {
      if (test(element)) {
        return element;
      }
    }
    return null;
  }
}
*/
