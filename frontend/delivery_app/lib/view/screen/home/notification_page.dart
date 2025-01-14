import 'package:flutter/material.dart';
import 'package:frontend/controller/notification_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_time.dart';
import 'package:frontend/data/model/notification_model.dart';
import 'package:get/get.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    NotificationControllerImp controller = Get.put(NotificationControllerImp());
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        final navigator = Navigator.of(context);
        bool value = await controller.saveChanges();
        if (value) {
          navigator.pop(result);
        }
      },
      child: Scaffold(
          backgroundColor: AppColor.background,
          appBar: AppBar(
              backgroundColor: AppColor.background,
              foregroundColor: AppColor.gray,
              // centerTitle: true,
              title: Text("Notifications".tr),
              titleTextStyle: Theme.of(context).textTheme.titleLarge),
          body: GetBuilder<NotificationControllerImp>(builder: (controller) {
            return ListView.builder(
                padding: const EdgeInsets.all(15),
                itemCount: controller.notifications.length,
                itemBuilder: (contrxt, index) {
                  return Dismissible(
                    key: Key("${controller.notifications[index].createdAt}"),
                    direction: DismissDirection.endToStart,
                     onDismissed: (direction) {
                      controller.dismissNotification(index);
                     },
                    child: InkWell(
                      onTap: (){
                        controller.goToOrderDetailsPage(index);
                      },
                      child: CustomNotificationTile(
                        notificationModel: controller.notifications[index],
                      ),
                    ),
                  );
                });
          })),
    );
  }
}

class CustomNotificationTile extends StatelessWidget {
  final NotificationModel notificationModel;
  const CustomNotificationTile({super.key, required this.notificationModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: AppColor.shadowColor,
      clipBehavior: Clip.antiAlias,
      color: AppColor.tileColor,
      child: ListTile(
        title: Row(
          children: [
            Text(
              "${notificationModel.title}",
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Visibility(
              visible: notificationModel.isNew ?? false,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(20)),
                child: Text(
                  "New",
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColor.white),
                ),
              ),
            )
          ],
        ),
        subtitle: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                "${notificationModel.body} ",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              getFormattedDate(notificationModel.createdAt!),
              style: Theme.of(context).textTheme.bodySmall,
              )
          ],
        ),
        leading: const Icon(
          Icons.notification_add,
          color: AppColor.primaryColor,
        ),
      ),
    );
  }
}
