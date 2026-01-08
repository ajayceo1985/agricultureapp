import 'package:lazygarden/data/models/pesticides_diary_model.dart';
import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';
import 'package:lazygarden/utils/db_helper.dart';

import '../../controllers/home/pesticides_controller.dart';
import '../../utils/all_imports.dart';

class PesticideDiaryScreen extends StatelessWidget {
  PesticideDiaryScreen({super.key});
  final controller = Get.put(PesticidesController());
  @override
  Widget build(BuildContext conAppText) {
    controller.getPesticidesDiary();
    controller.noteController.text = DbHelper().getUserModel()?.dairyNote ?? "";
    return Scaffold(
      appBar: commonAppBar(isLeading: false, title: AppString.gardenWorkDiary),
      body: Obx(
        () =>
            controller.pesticidesYearDetail.isEmpty
                ? DbHelper().getUserModel()?.subscribe.toString() == "2" ||
                        DbHelper().getUserModel()?.subscribe.toString() == "3"
                    ? Column(
                      children: [
                        SizedBox(height: 20),
                        AppEmptyWidget(text:AppString.dataWillBe),
                        SizedBox(height: 20),
                        AppTextField(
                          maxLines: 5,
                          controller: controller.noteController,
                          maxLength: 200,
                          title: AppString.note,
                          hintText: AppString.enterYourNote,
                        ),
                        SizedBox(height: 20),
                        AppButton(
                          text: AppString.saveNote,
                          onTap: () {
                            if (controller.noteController.text.trim().isEmpty) {
                              Utils.showErrorDialog(AppString.pleaseEnterNote);
                              return;
                            }
                            controller.updateDairyNote();
                          },
                        ),
                        SizedBox(height: 20),
                      ],
                    ).paddingSymmetric(horizontal: 20)
                    : Center(
                      child: AppEmptyWidget(text: AppString.youNeedToBuy),
                    )
                : SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      _buildHeaderRow(),
                      _buildDataRows(controller.pesticidesYearDetail),
                      SizedBox(height: 30),
                      _buildTotals(
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.used
                            ?.nitrogen,
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.used
                            ?.phosphorus,
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.used
                            ?.cadmium,
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.total
                            ?.nitrogen,
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.total
                            ?.phosphorus,
                        controller
                            .pesticidesDiary
                            .value
                            ?.summary
                            ?.total
                            ?.cadmium,
                      ),
                      SizedBox(height: 20),
                      AppTextField(
                        maxLines: 5,
                        controller: controller.noteController,
                        maxLength: 200,
                        title: AppString.note,
                        hintText: AppString.enterYourNote,
                      ),
                      SizedBox(height: 20),
                      AppButton(
                        text: AppString.saveNote,
                        onTap: () {
                          if (controller.noteController.text.trim().isEmpty) {
                            Utils.showErrorDialog(AppString.pleaseEnterNote);
                            return;
                          }
                          controller.updateDairyNote();
                        },
                      ),
                      SizedBox(height: 20),
                      AppButton(
                        text: AppString.addWorkDiary,
                        onTap: () {
                          controller.monthController.clear();
                          controller.fertilizerController.clear();
                          Get.toNamed(AppRoutes.addWorkDiary);
                        },
                      ),

                      SizedBox(height: 20),
                    ],
                  ),
                ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        SizedBox(width: 60),
        Expanded(
          child: AppText(
            text: AppString.month,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: AppText(
            text: AppString.fertilizer,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: AppText(
            text: AppString.quantityM,
            textSize: 15,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
        ),

        SizedBox(width: 20),
      ],
    );
  }

  Widget _buildTotals(nValue, pValue, kValue, nTotal, pTotal, kTotal) {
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
              child: AppText(text: "Nutritions", fontWeight: FontWeight.bold),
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
        TableRow(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(text: "Already used", fontWeight: FontWeight.bold),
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
        TableRow(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: AppText(text: "Total", fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$nTotal g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$pTotal g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                text: "$kTotal g/m²",
                textAlign: TextAlign.center,
                textSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDataRows(List<Details> pesticidesYearDetail) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: pesticidesYearDetail.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final item = pesticidesYearDetail[index];
        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                if (item.isApplied == 0) {
                  controller.applyToggle(item.id ?? "0", 1);
                } else {
                  controller.applyToggle(item.id ?? "0", 0);
                }
              },
              child: Icon(
                item.isApplied == 0
                    ? Icons.check_box_outline_blank
                    : Icons.check_box,
              ),
            ),
            SizedBox(width: 40),
            Expanded(
              child: AppText(
                text: item.month ?? "-",
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.05),
            Expanded(
              child: AppText(
                text: item.pesticideName ?? "-",
                textSize: 14,
                maxLines: 2,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.08),
            Expanded(
              child: AppText(
                text:
                    "${double.parse(item.quantityPerSqm?.toString() ?? "0")} g",
                textSize: 14,
                textAlign: TextAlign.center,
              ),
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(
                  AppRoutes.addWorkDiary,
                  arguments: {
                    "month": item.month,
                    "pesticideName": item.pesticideName,
                    "quantityPerSqm": item.quantityPerSqm,
                    "id": item.id,
                    "nitrogen": item.nitrogen,
                    "phosphorus": item.phosphorus,
                    "cadmium": item.cadmium,
                  },
                );
              },
              child: Icon(Icons.edit),
            ),
            SizedBox(width: 5),
          ],
        ).paddingOnly(top: 20);
      },
    );
  }
}
