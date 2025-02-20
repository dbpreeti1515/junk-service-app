import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';

import '../../constants/app_sizes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final Color titleColor;
  final VoidCallback? onBack;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.titleColor = Colors.black,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: Colors.black),
              onPressed: onBack ?? () => Get.back(),
            )
          : null,
      title: MyTextPoppins(
        text : title,
          color: titleColor,
          fontSize: 18,
          height: AppSizer.height*0.02,
          fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
