import 'package:lazygarden/controllers/water_management_controller.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/db_helper.dart';

import '../home/lawn_details.dart';

class WaterManagementScreen extends StatelessWidget {
  WaterManagementScreen({super.key}) {
    controller.getProfileApi();
  }

  final controller = Get.put(WaterManagementController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        title:
            DbHelper().getUserModel()?.isSurvey == 1
                ? AppString.waterAdjustment
                : AppString.waterManagement,
      ),
      body: Column(
        children: [
          SizedBox(height: Get.height * 0.05),
          Row(
            children: [
              Expanded(
                child: AppText(
                  text: AppString.waterRequirement,
                  textSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                onPressed: controller.decrement,
                icon: Icon(Icons.remove, size: 18),
              ),
              Obx(
                () => Text(
                  '${controller.count}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: AppTextWeight.semiBoldText,
                  ),
                ),
              ),

              IconButton(
                onPressed: controller.increment,
                icon: Icon(Icons.add, size: 15),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: AppText(
                  text: AppString.daysPerWeek,
                  textSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                onPressed: controller.upperWaterDecrement,
                icon: Icon(Icons.remove, size: 18),
              ),
              Obx(
                () => Text(
                  '${controller.upperWater.value}',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: AppTextWeight.semiBoldText,
                  ),
                ),
              ),

              IconButton(
                onPressed: controller.upperWaterIncrement,
                icon: Icon(Icons.add, size: 15),
              ),
            ],
          ),
          SizedBox(height: 50),
          AppButton(
            text: AppString.save,
            onTap: () {
              controller.updateWater();
            },
          ),
          Spacer(),
          AppButton(
            text: AppString.editYourLawnDetails,
            onTap: () {
              Get.to(
                LawnDetails(type: {"type": "1"}),
                transition: Transition.rightToLeft,
              );
            },
          ),
          SizedBox(height: 20),
        ],
      ).paddingSymmetric(horizontal: 20, vertical: 15),
    );
  }
}
