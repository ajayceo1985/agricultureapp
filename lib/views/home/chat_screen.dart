import 'package:lazygarden/utils/all_imports.dart';
import 'package:lazygarden/utils/app_empty_widget.dart';

import '../../controllers/home/chat_controller.dart';
import '../../generated/assets.dart';

class ChatScreen extends StatelessWidget {
  final controller = Get.put(ChatController());
  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getListMessages();
    return Scaffold(
      appBar: commonAppBar(isLeading: true, title: AppString.aiGardenAssistant),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Obx(
                () =>
                    controller.messages.isEmpty
                        ? AppEmptyWidget(text: "No Chat Found")
                        : ListView.builder(
                          reverse: true,
                          physics: ClampingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          itemCount: controller.messages.length,
                          itemBuilder: (context, index) {
                            final msg = controller.messages[index];
                            if (msg.isLoading) {
                              return Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xffDFF5D9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Dot(),
                                      SizedBox(width: 4),
                                      Dot(delay: 200),
                                      SizedBox(width: 4),
                                      Dot(delay: 400),
                                    ],
                                  ),
                                ),
                              );
                            }
                            return Align(
                              alignment:
                                  msg.isUser ?? false
                                      ? Alignment.centerRight
                                      : Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                      vertical: 6,
                                    ),
                                    padding: const EdgeInsets.all(12),
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.of(context).size.width *
                                          0.7,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          msg.isUser ?? false
                                              ? Colors.grey.shade200
                                              : Color(0xffDFF5D9),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      msg.message ?? "",
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  msg.isUser == false
                                      ? Row(
                                        children: [
                                          SizedBox(width: 10),
                                          GestureDetector(
                                            onTap: () {
                                              Clipboard.setData(
                                                ClipboardData(
                                                  text: msg.message ?? "",
                                                ),
                                              );
                                              Utils.sucessSnackBar(
                                                AppString.textCopySuccessfully,
                                              );
                                            },
                                            child: Icon(Icons.copy, size: 15),
                                          ),

                                          SizedBox(width: 10),
                                          /*     Obx(
                                            () =>
                                                GestureDetector(
                                              onTap: () async {
                                                for(var element in controller.messages){
                                                  element.isSpeech?.value = false;
                                                }
                                                msg.isSpeech?.value =
                                                    !(msg.isSpeech?.value ??
                                                        false);
                                                if (msg.isSpeech?.value ??
                                                    false) {
                                                  controller.speak(
                                                    msg.message ?? "",
                                                    index,
                                                  );
                                                } else {
                                                  await controller.flutterTts
                                                      .stop();
                                                }
                                              },
                                              child: Icon(
                                                Icons.volume_up,
                                                size: 15,
                                                color:
                                                    msg.isSpeech?.value == true
                                                        ? Colors.blue
                                                        : AppColor.blackColor,
                                              ),
                                            ),
                                          ),*/
                                        ],
                                      )
                                      : SizedBox.shrink(),
                                ],
                              ),
                            );
                          },
                        ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.chatController,
                        decoration: InputDecoration(
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Obx(
                              () =>
                                  controller.chatLoad.value
                                      ? AppButton(
                                        text: AppString.send,
                                        borderRadius: 100,
                                        onTap: () {
                                          if (controller.chatController.text
                                              .trim()
                                              .isEmpty) {
                                            Utils.showErrorDialog(
                                              AppString.pleaseEnterMessage,
                                            );
                                            return;
                                          }
                                          controller.getChatLimit();
                                        },
                                        height: 20,
                                        width: 100,
                                        textSize: 12,
                                      )
                                      : SizedBox.shrink(),
                            ),
                          ),
                          hintStyle: TextStyle(fontSize: 12),
                          hintText: AppString.askMeAnything.tr,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ).paddingOnly(left: 15, right: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
