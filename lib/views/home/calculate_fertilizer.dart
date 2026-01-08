import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:lazygarden/utils/all_imports.dart';
import '../../controllers/home/calculate_fertilizer_controller.dart';

class CalculateFertilizer extends StatelessWidget {
  CalculateFertilizer({super.key});
  final controller = Get.put(CalculateFertilizerController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(25.0),
        child: AppButton(
          text: "Submit",
          onTap: () async {
            controller.submitTask();
          },
        ),
      ),
      appBar: commonAppBar(isLeading: true, title: "Add Task"),
      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Obx(
          () => Column(
            children: [
              SizedBox(height: 10),
              AppTextField(
                title: "Choose Category",
                hintText: "Select Category",
                controller: controller.categoryController,
                onTap: () async {
                  controller.showCategoryBottomSheet(context);
                },
                readOnly: true,
                suffixIcon: Icon(
                  Icons.arrow_drop_down_sharp,
                  color: AppColor.blackColor.withOpacity(0.3),
                ),
              ),
              SizedBox(height: 20),
              if (controller.selectedCategory.value == "Mowing") ...[
                mowingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Watering") ...[
                wateringFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Fertilizing") ...[
                fertilizingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Scarifying") ...[
                scarifyingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Aerating") ...[
                aeratingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Sanding") ...[
                sandingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Edge Cutting") ...[
                edgeCuttingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Reseeding") ...[
                reseedingFields(),
                SizedBox(height: 20),
              ],
              if (controller.selectedCategory.value == "Herbicide") ...[
                herbicideFields(),
                SizedBox(height: 20),
              ],
              GestureDetector(
                onTap: () {
                  controller.cameraHelper.openImagePicker();
                },
                child: Obx(
                  () =>
                      controller.imagePath.value == ""
                          ? Container(
                            height: 180,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColor.greyColor.withOpacity(0.2),
                            ),
                            child: Center(
                              child: Column(
                                spacing: 5,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    CupertinoIcons.camera,
                                    color: AppColor.blackColor,
                                  ),
                                  AppText(text: "Upload Image", textSize: 12),
                                ],
                              ),
                            ),
                          )
                          : Container(
                            height: 180,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: FileImage(
                                  File(controller.imagePath.value ?? ""),
                                ),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                ),
              ),
              SizedBox(height: 20),
              AppTextField(
                title: "Serial Appointment",
                hintText: "Select Appointment",
                controller: controller.appointmentController,
                onTap: () async {
                  controller.showAppointmentDropDown(context);
                },
                readOnly: true,
                suffixIcon: Icon(
                  Icons.arrow_drop_down_sharp,
                  color: AppColor.blackColor.withOpacity(0.3),
                ),
              ),

              SizedBox(height: 20),
              AppTextField(
                onTap: () async {
                  controller.dateController.text = await Utils.selectDate(
                    initialDate: DateTime.now(),
                    firstDate: DateTime(
                      DateTime.now().year,
                      DateTime.now().month,
                      DateTime.now().day,
                    ),
                    lastDate: DateTime(
                      DateTime.now().year + 1,
                      DateTime.now().month,
                      DateTime.now().day,
                    ),
                  );
                },
                title: "Reminder",
                controller: controller.dateController,
                hintText: "Select Date",
                readOnly: true,
                suffixIcon: Icon(
                  Icons.date_range,
                  color: AppColor.blackColor.withOpacity(0.3),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ).paddingSymmetric(horizontal: 20, vertical: 20),
    );
  }

  Widget mowingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          title: "Mowing Time",
          controller: controller.mowingTimeController,
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
        AppTextField(
          title: "Grass Length (before)",
          hintText: "Enter Grass Length",
          controller: controller.mowingGrassLengthBeforeController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Grass Length (after)",
          hintText: "Enter Grass Length",
          controller: controller.mowingGrassLengthAfterController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget wateringFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Watering Time",
          controller: controller.wateringTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
        AppTextField(
          title: "Liter per m²",
          hintText: "Enter liters",
          controller: controller.wateringLPerM2Controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        Row(
          children: [
            Obx(
              () => Checkbox(
                value: controller.wateringCheckBox.value,
                onChanged: (val) {
                  controller.wateringCheckBox.value = val ?? false;
                },
                activeColor: AppColor.themeColor,
              ),
            ),
            AppText(text: "Raining"),
          ],
        ),
      ],
    );
  }

  Widget fertilizingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          title: "Fertilizing Time",
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          controller: controller.fertilizingTimeController,
          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
        AppTextField(
          title: "Fertilizer",
          hintText: "Select Fertilizer",
          onTap:
              controller.selectedFertilizer.value == "Create Your Own"
                  ? () {}
                  : () {
                    controller.showFertilizerBottomSheet(Get.context!);
                  },
          readOnly:
              controller.selectedFertilizer.value == "Create Your Own"
                  ? false
                  : true,
          // readOnly: selectedFertilizer.value == "" ? true : false,
          controller: controller.fertilizerController,
          focusNode: controller.fertilizerFocusNode,
          suffixIcon: GestureDetector(
            onTap: () {
              controller.showFertilizerBottomSheet(Get.context!);
            },
            child: Icon(
              Icons.arrow_drop_down_sharp,
              color: AppColor.blackColor.withOpacity(0.3),
            ),
          ),
        ),
        AppTextField(
          title: "G per m²",
          hintText: "Enter value",
          keyboardType: TextInputType.number,
          controller: controller.fertilizerGPerM2Controller,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Nutrition content",
          hintText: "Nutrition value",
          controller: controller.nutritionContentController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget herbicideFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Working Time",
          controller: controller.herbicideTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),

        AppTextField(
          title: "G per m²",
          hintText: "Enter value",
          controller: controller.herbicideGPerM2Controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Fertilizer Name",
          hintText: "Enter Name",
          controller: controller.herbicideFertilizeNameController,
        ),
        AppTextField(
          title: "Amount",
          hintText: "Enter amount",
          keyboardType: TextInputType.number,
          controller: controller.herbicideAmountController,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget scarifyingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Work Time",
          controller: controller.scarifyingTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),

        AppTextField(
          title: "Depth (mm)",
          hintText: "Enter value",
          controller: controller.scarifyingDepthController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget aeratingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Working Time",
          controller: controller.aeratingTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),

        AppTextField(
          title: "Depth (cm)",
          hintText: "Enter value",
          controller: controller.aeratingDepthController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Diameter (mm)",
          hintText: "Enter value",
          keyboardType: TextInputType.number,
          controller: controller.aeratingDiameterController,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Holes per m²",
          hintText: "Enter value",
          keyboardType: TextInputType.number,
          controller: controller.aeratingHolesPerM2Controller,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget sandingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Working Time",
          controller: controller.sandingTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),

        AppTextField(
          title: "Kg per m²",
          hintText: "Enter value",
          controller: controller.sandingKGerM2Controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Used Sand Grain min",
          hintText: "Enter value input with Grain min",
          keyboardType: TextInputType.number,
          controller: controller.sandingUsedSandGrainMinController,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),   AppTextField(
          title: "Used Sand Grain max",
          hintText: "Enter value input with Grain max",
          keyboardType: TextInputType.number,
          controller: controller.sandingUsedSandGrainMaxController,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
      ],
    );
  }

  Widget edgeCuttingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Working Time",
          controller: controller.edgeCuttingTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
      ],
    );
  }

  Widget reseedingFields() {
    return Column(
      spacing: 20,
      children: [
        AppTextField(
          hintText: "Enter your time in minuets",
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          keyboardType: TextInputType.number,
          title: "Reseeding Time",
          controller: controller.reseedingTimeController,

          suffixIcon: Icon(
            CupertinoIcons.clock,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
        AppTextField(
          title: "G per m²",
          hintText: "Enter value",
          keyboardType: TextInputType.number,
          controller: controller.reseedingGPerM2Controller,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        AppTextField(
          title: "Seeds Used",
          hintText: "Seeds Used",
          controller: controller.seedsUsedController,
          onTap: () async {
            controller.seedsUsedDropDown(Get.context!);
          },
          readOnly: true,
          suffixIcon: Icon(
            Icons.arrow_drop_down_sharp,
            color: AppColor.blackColor.withOpacity(0.3),
          ),
        ),
      ],
    );
  }
}
