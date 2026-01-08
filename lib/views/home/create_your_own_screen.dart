import 'package:flutter/material.dart';
import 'package:lazygarden/utils/all_imports.dart';

import '../../controllers/home/create_your_own_controller.dart';

class CreateYourOwnScreen extends StatelessWidget {
  CreateYourOwnScreen({super.key});
  final controller = Get.put(CreateYourOwnController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(25.0),
        child: AppButton(
          text: AppString.add,
          onTap: () async {
            if (controller.monthController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseSelectMonth);
              return;
            }
            if (controller.fertilizerName.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseEnterFertilizerName);
              return;
            }
            if (controller.quantityPerSquareMete.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseEnterQuantity);
              return;
            }
            if (controller.nitrogenController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseEnterNitrogenValue);
              return;
            }
            if (controller.phosphorsController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseEnterPhosphorsValue);
              return;
            }
            if (controller.potassiumController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseEnterPotassiumValue);
              return;
            }
            controller.updatePesticides();
          },
        ),
      ),
      appBar: commonAppBar(isLeading: true, title: AppString.createYourOwn),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          spacing: 20,
          children: [
            AppTextField(
              onTap: () {
                controller.showMonthBottomSheet();
              },
              readOnly: true,
              title: AppString.month,
              hintText: AppString.enterYourMonth,
              controller: controller.monthController,
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
            AppTextField(
              title: AppString.fertilizer,
              hintText: AppString.enterYourFertilizer,
              controller: controller.fertilizerName,
            ),
            AppTextField(
              title: AppString.quantity,
              hintText: AppString.quantityFertilizer,
              controller: controller.quantityPerSquareMete,
              keyboardType: TextInputType.number,
            ),
            AppTextField(
              title: AppString.nitrogen,
              hintText: AppString.enterYourNitrogenValue,
              controller: controller.nitrogenController,
              keyboardType: TextInputType.number,
            ),
            AppTextField(
              title: AppString.phosphorus,
              hintText: AppString.enterYourPhosphorus,
              controller: controller.phosphorsController,
              keyboardType: TextInputType.number,
            ),
            AppTextField(
              title: AppString.potassium,
              hintText: AppString.enterPotassiumValue,
              controller: controller.potassiumController,
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
    );
  }
}
