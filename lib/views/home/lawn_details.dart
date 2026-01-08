import 'package:lazygarden/routes/routes_page.dart';
import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/common_dialog.dart';
import 'package:lazygarden/utils/db_helper.dart';

import '../../controllers/home/lawan_detail_controller.dart';

class LawnDetails extends StatefulWidget {
  Map<String, dynamic>? type;
  LawnDetails({super.key, this.type});

  @override
  State<LawnDetails> createState() => _LawnDetailsState();
}

class _LawnDetailsState extends State<LawnDetails> {
  final controller = Get.put(LawnDetailController());
  @override
  void initState() {
    controller.getLawnDetail(widget.type?['type']);
    super.initState();
  }

  bool allQuestionsAnswered() {
    for (var question in controller.questionList) {
      if (question?.selectIndex == -1) {
        return false; // If any question is not answered
      }
    }
    return true; // All questions have answers
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: commonAppBar(
        isLeading: true,
        onPressed: () {
          if (controller.currentPage > 0) {
            controller.currentPage--;
            setState(() {});
          } else {
            Get.back();
          }
        },
        title: AppString.enterYourLawnDetail,
      ),
      body: Obx(() {
        if (controller.questionList.isEmpty) {
          return SizedBox.shrink(); // or Shimmer
        }

        final startIndex = controller.currentPage * controller.questionsPerPage;
        final endIndex =
            (startIndex + controller.questionsPerPage) >
                    controller.questionList.length
                ? controller.questionList.length
                : (startIndex + controller.questionsPerPage);
        final visibleQuestions = controller.questionList.sublist(
          startIndex,
          endIndex,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                physics: ClampingScrollPhysics(),
                children: [
                  ...visibleQuestions.map((data) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppText(
                            text:
                                DbHelper().getLanguage() == "eng"
                                    ? data?.questionEn ?? ""
                                    : data?.questionDe ?? "",
                            textSize: 17,
                            fontWeight: AppTextWeight.semiBoldText,
                          ),
                        ),
                        SizedBox(height: 10),
                        ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 15),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, indexs) {
                            var answerData = data?.answers?[indexs];
                            return RadioListTile(
                              dense: true,
                              activeColor: AppColor.themeColor,
                              contentPadding: EdgeInsets.symmetric(vertical: 0),
                              visualDensity: VisualDensity(
                                horizontal: 0,
                                vertical: -4,
                              ),
                              title: AppText(
                                text:
                                    DbHelper().getLanguage() == "eng"
                                        ? answerData?.answerEn ?? ""
                                        : answerData?.answerDe ?? "",
                                textSize: 14,
                                fontWeight: AppTextWeight.mediumText,
                              ),
                              value: indexs,
                              groupValue: data?.selectIndex,
                              onChanged: (val) {
                                setState(() {
                                  controller.answerDetail.removeWhere(
                                    (element) => element.questionId == data?.id,
                                  );
                                  controller.answerDetail.add(
                                    AnswerModel(
                                      questionId: data?.id,
                                      answerId: answerData?.id,
                                    ),
                                  );
                                  print(controller.answerDetail.length);
                                  data?.selectIndex = val;
                                });
                              },
                            );
                          },
                          itemCount: data?.answers?.length ?? 0,
                        ),

                        Divider(color: AppColor.blackColor),
                      ],
                    );
                  }).toList(),
                ],
              ),
            ),
            AppButton(
              text:
                  ((controller.currentPage + 1) * controller.questionsPerPage >=
                          controller.questionList.length)
                      ? AppString.submit
                      : AppString.next,
              onTap: () {
                if ((controller.currentPage + 1) * controller.questionsPerPage <
                    controller.questionList.length) {
                  controller.currentPage++;
                  setState(() {});
                } else {
                  controller.addLawnDetail(widget.type?['type'] == "0");
                }
              },
            ).paddingSymmetric(horizontal: 20, vertical: 20),
          ],
        );
      }),
    );
  }
}
