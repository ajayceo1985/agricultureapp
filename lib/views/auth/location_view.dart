import 'package:lazygarden/controllers/sign_up_controller.dart';
import 'package:lazygarden/generated/assets.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../utils/comman_text_field_location.dart';

class LocationView extends StatelessWidget {
  LocationView({super.key});
  final controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(isLeading: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          spacing: 10,
          children: [
            Image.asset(Assets.imagesZipcodePage, height: 200, width: 200),
            Center(
              child: AppText(
                text: AppString.location,
                textSize: AppTextSize.textSize22,
                fontWeight: AppTextWeight.boldText,
              ),
            ),

            AppText(
              text: AppString.pleaseEnterYourCurrentLocation,
              textSize: AppTextSize.textSize12,
              textAlign: TextAlign.center,
              lineHeight: 1.4,
              color: Colors.black.withValues(alpha: 0.5),
            ),
            CommonTextFieldLocation(
              hintText: AppString.enterYourLocation,
              controller: controller.zipController,
              getPlaceDetailWithLatLng: (prediction) {
                controller.latitude.value = prediction.lat.toString();
                controller.longitude.value = prediction.lng.toString();
                controller.address.value = prediction.description.toString();
              },
            ),
            SizedBox(height: 5),
            AppButton(
              text: AppString.next,
              onTap: () {
                if (controller.latitude.value == "") {
                  Utils.showErrorDialog(AppString.selectValidLocation);
                  return;
                }
                controller.locationUpdate();
              },
            ),
          ],
        ),
      ),
    );
  }
}
