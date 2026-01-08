import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../../utils/all_imports.dart';
import '../../controllers/cms_controller.dart';

class CmsView extends StatelessWidget {
  final String screenType;
  CmsView({super.key, required this.screenType}) {
    controller.cmsApi(screenType);
  }
  final controller = Get.put(CmsController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        title:
            screenType == "1"
                ? AppString.privacyPolicy
                : screenType == "2"
                ? AppString.termsAndCondition
                : screenType == "4"
                ? AppString.premiumDescription
                : AppString.aboutUs,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
        child: Column(
          children: [
            Obx(
              () => HtmlWidget(
                controller.cmsDetail.value,
                textStyle: TextStyle(
                  color: Colors.black.withValues(alpha: 0.8),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
