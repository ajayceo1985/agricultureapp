import 'package:flutter/material.dart';
import 'package:lazygarden/utils/all_imports.dart';
import '../../controllers/home/fertilizer_controller.dart';

class FertilizerSuggestionScreen extends StatelessWidget {
  FertilizerSuggestionScreen({super.key});
  final controller = Get.put(FertilizerController());
  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) {
      controller.getPesticidesList(0);
      controller.setData(Get.arguments);
    } else {
      controller.getPesticidesList(1);
    }
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(25.0),
        child: AppButton(
          text: Get.arguments != null ? AppString.update : AppString.add,
          onTap: () async {
            if (controller.monthController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseSelectMonth);
              return;
            }
            if (controller.fertilizerController.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseSelectFertilizer);
              return;
            }
            if (controller.quantityPerSquareMeter.text.trim().isEmpty) {
              Utils.showErrorDialog(AppString.pleaseSelectQuantity);
              return;
            }
            if (Get.arguments != null) {
              controller.updateSuggestionPesticides(Get.arguments['id']);
            } else {
              controller.updatePesticides();
            }
          },
        ),
      ),
      appBar: commonAppBar(
        isLeading: true,
        title: AppString.fertilizerSuggestion,
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 20,
          children: [
            AppTextField(
              onTap:
                  Get.arguments != null
                      ? null
                      : () {
                        controller.showMonthBottomSheet();
                      },
              readOnly: true,
              title: AppString.month,
              hintText: AppString.enterYourMonth,
              controller: controller.monthController,
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
            AppTextField(
              onTap: () {
                controller.showPesticidesBottomSheet();
              },
              readOnly: true,
              title: AppString.fertilizer,
              hintText: AppString.enterYourFertilizer,
              controller: controller.fertilizerController,
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
            AppTextField(
              controller: controller.quantityPerSquareMeter,
              hintText: AppString.quantityFertilizer,
              title: AppString.quantity,
              onChanged: (val) {
                if (val.isNotEmpty) {
                  controller.selectedNitrogen.value = controller
                      .getValuePerSquareMeter(
                        num.parse(val.toString()) * 1,
                        controller.selectedNitrogenPercentage.value,
                      );
                  controller.selectedPhosphors.value = controller
                      .getValuePerSquareMeter(
                        num.parse(val.toString()) * 1,
                        controller.selectedPhosphorsPercentage.value,
                      );
                  controller.selectedPotassium.value = controller
                      .getValuePerSquareMeter(
                        num.parse(val.toString()) * 1,
                        controller.selectedPotassiumPercentage.value,
                      );
                }
              },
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
              controller: controller.phosphorusController,
              keyboardType: TextInputType.number,
            ),
            AppTextField(
              title: AppString.potassium,
              hintText: AppString.enterPotassiumValue,
              controller: controller.potassiumController,
              keyboardType: TextInputType.number,
            ),


            Obx(
              () =>
                  controller.selectedNitrogen.value == 0
                      ? SizedBox.shrink()
                      : Get.arguments != null
                      ? SizedBox.shrink()
                      : _buildTotals(
                        controller.selectedNitrogen.value.toStringAsFixed(2),
                        controller.selectedPhosphors.value.toStringAsFixed(2),
                        controller.selectedPotassium.value.toStringAsFixed(2),
                      ),
            ),
          ],
        ).paddingAll(20),
      ),
    );
  }

  Widget _buildTotals(nValue, pValue, kValue) {
    return Table(
      border: TableBorder.all(color: Colors.black12),
      columnWidths: const {
        0: FlexColumnWidth(1.5),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.blue.shade50),
          children: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.nutritions,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "N",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "P",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: "K",
                textAlign: TextAlign.center,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        // Values row
        TableRow(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(
                text: AppString.total,
                fontWeight: FontWeight.bold,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$nValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$pValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$kValue g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
