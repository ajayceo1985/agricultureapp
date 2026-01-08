import 'package:lazygarden/utils/all_imports.dart';

import '../../controllers/home/pesticides_controller.dart';

class AddWorkDiaryScreen extends StatelessWidget {
  AddWorkDiaryScreen({super.key});
  final controller = Get.put(PesticidesController());
  @override
  Widget build(BuildContext context) {
    if (Get.arguments != null) {
      controller.setData(Get.arguments);
    }
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(25.0),
        child: AppButton(
          text: Get.arguments != null ? "Update" : "Add",
          onTap: () async {
            if (controller.monthController.text.trim().isEmpty) {
              Utils.showErrorDialog("Please select month");
              return;
            }
            if (controller.fertilizerController.text.trim().isEmpty) {
              Utils.showErrorDialog("Please select fertilizer");
              return;
            }
            if (controller.quantityPerSquareMeter.text.trim().isEmpty) {
              Utils.showErrorDialog("Please enter quantity");
              return;
            }
            if (Get.arguments != null) {
              controller.updateWorkDiary(Get.arguments['id']);
            } else {
              controller.addWorkDiary();
            }
          },
        ),
      ),
      appBar: commonAppBar(
        isLeading: true,
        title: Get.arguments != null ? "Edit Work Diary" : "Work Diary",
      ),
      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Column(
          spacing: 20,
          children: [
            AppTextField(
              readOnly: true,
              controller: controller.monthController,
              onTap: () {
                controller.showMonthBottomSheet();
              },
              title: "Month",
              hintText: "Select Month",
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
            AppTextField(
              onTap: () {
                controller.showPesticidesBottomSheet();
              },
              readOnly: true,
              title: "Fertilizer",
              hintText: "Enter your Fertilizer",
              controller: controller.fertilizerController,
              suffixIcon: Icon(Icons.arrow_drop_down),
            ),
            /*    AppTextField(
              readOnly: true,
              controller: controller.quantityPerSquareMeter,
              hintText: "Quantity per Square Meter(g)",
              title: "Quantity",

              keyboardType: TextInputType.number,
            ),*/
          ],
        ).paddingSymmetric(horizontal: 20, vertical: 20),
      ),
    );
  }
}
