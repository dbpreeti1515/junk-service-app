import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/data/notification/controller/notification_controller.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';
import '../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../utils/components/text/my_text.dart';
import '../../../utils/utils.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController notificationController =
      Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Notifications'),
        body: notificationController.notifications.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      CupertinoIcons.bell_slash,
                      color: Colors.grey,
                      size: width * 0.1,
                    ),
                    MyTextPoppins(
                      text: "No notifications found",
                      fontWeight: FontWeight.w600,
                      fontSize: height * 0.02,
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04, vertical: height * 0.02),
                itemCount: notificationController.notifications.length,
                itemBuilder: (context, index) {
                  var notification =
                      notificationController.notifications[index];
                  return NotificationItem(
                    icon: AppImages.notificationIcon,
                    heading: "${notification.title}" ?? '',
                    description: notification.message ?? '',
                    time: Utils().timeAgo(notification.createdAt ?? ''),
                  );
                }),
      );
    });
  }
}

class NotificationItem extends StatelessWidget {
  final String icon;
  final String heading;
  final String description;
  final String time;

  const NotificationItem({
    super.key,
    required this.icon,
    required this.heading,
    required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      margin: EdgeInsets.only(bottom: height * 0.02),
      padding: EdgeInsets.fromLTRB(
          width * 0.035, height * 0.015, width * 0.02, height * 0.015),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  SizedBox(height: height * 0.01),
                  SvgPicture.asset(icon,
                      color: Colors.blue, width: width * 0.055),
                ],
              ),
              SizedBox(width: width * 0.02),
              SizedBox(
                width: width * 0.6,
                child: MyTextPoppins(
                  text: heading,
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue.shade700,
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  fontSize: width * 0.028,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.01),
          Padding(
            padding: EdgeInsets.only(left: width * 0.075),
            child: MyTextPoppins(
              text: description,
              fontSize: width * 0.04,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
