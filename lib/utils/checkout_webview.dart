import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/db_helper.dart';

import 'all_imports.dart';

class WebViewCheckout extends StatefulWidget {
  const WebViewCheckout({super.key, required this.checkoutUrl});
  final String checkoutUrl;
  @override
  State<WebViewCheckout> createState() => _WebViewCheckoutState();
}

class _WebViewCheckoutState extends State<WebViewCheckout> {
  late final InAppWebViewController webViewController;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
  }

  void handleUrlChanged(String url) {
    if (url.contains('/order-received/') ||
        url.contains('checkout/success') ||
        url.contains('thank-you') ||
        url.contains('thank_you')) {
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;
        DbHelper().saveCartId("");
        DbHelper().saveCartValue(0);
        DbHelper().saveIsUserOrder(true);
        Get.offAllNamed(AppRoutes.dashBoardView);
      });
    }
    if (url.contains('/member-login/')) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(const SnackBar(content: Text('Unauthorized User')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: commonAppBar(isLeading: true, title: AppString.checkOut),
      body: Stack(
        children: [
          InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(widget.checkoutUrl)),
            onWebViewCreated: (controller) {
              webViewController = controller;
            },
            onLoadStart: (controller, url) {
              setState(() {
                isLoading = true;
              });
            },
            onLoadStop: (controller, url) async {
              setState(() {
                isLoading = false;
              });
              if (url != null) handleUrlChanged(url.toString());

              // Hide unwanted element
              await controller.evaluateJavascript(
                source: """
                  var elements = document.getElementsByClassName("_19gi7yt0 _19gi7yth _1fragemfq _19gi7ytb");
                  if (elements.length > 0) {
                    elements[0].style.display = "none";
                  }
                """,
              );
            },
            onLoadError: (controller, url, code, message) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Failed to load page. Please check your internet connection.',
                  ),
                ),
              );
            },
            onLoadHttpError: (controller, url, statusCode, description) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('HTTP Error $statusCode: $description')),
              );
            },
          ),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(color: AppColor.themeColor),
            ),
        ],
      ),
    );
  }
}
