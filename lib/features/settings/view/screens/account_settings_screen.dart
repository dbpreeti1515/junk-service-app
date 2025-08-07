import 'package:flutter/material.dart';

import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../widgets/account_delete_pop_up.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: CustomAppBar(
          title: 'Account Settings',
        ),
        body: GestureDetector(
          onTap: () {
            showDeleteAccountDialog(context);
          },
          child: Container(
            margin: EdgeInsets.symmetric( horizontal: width * 0.035, vertical: height * 0.025),
            child: BorderContainer(
                containerHeight: height * 0.13,
                padding: EdgeInsets.symmetric( horizontal: width * 0.03, vertical: height * 0.02),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            MyTextPoppins(
                              text: 'Delete your account',
                              fontSize: height * 0.02,
                            ),
                          ],
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: AppColor.black,
                          size: 15,
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.004),
                    SizedBox(
                      width: width * 0.85,
                      child: MyTextPoppins(
                        text: 'Your account and all related information will be permanently deleted.',
                      ),
                    ),
                  ],
                )),
          ),
        ));
  }
}

class BorderContainer extends StatelessWidget {
  BorderContainer(
      {super.key,
      required this.child,
      this.borderRadius,
      this.containerHeight,
      this.padding});
  final Widget child;
  double? containerHeight;
  EdgeInsets? padding;
  BorderRadiusGeometry? borderRadius;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      width: width,
      height: containerHeight,
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.01,
          ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.grey.withOpacity(0.5)),
        borderRadius: borderRadius ?? BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}
