import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';
import '../../constants/app_sizes.dart';
import '../text/my_text.dart';

class CustomBottomSheet extends StatefulWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final String? buttonText;
  final String? otherButtonText;
  final VoidCallback? onButtonPressed;
  final bool showButton;
  final bool showCrossButton;
  final bool autoClose;
  final int autoCloseDuration;
  final double? height;

  const CustomBottomSheet({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.buttonText,
    this.onButtonPressed,
    this.showButton = false,
    this.showCrossButton = false,
    this.autoClose = false,
    this.autoCloseDuration = 4,
    this.height,
    this.otherButtonText,
  });

  @override
  State<CustomBottomSheet> createState() => _CustomBottomSheetState();
}

class _CustomBottomSheetState extends State<CustomBottomSheet> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // Auto-close logic (if enabled)
    if (widget.autoClose) {
      _timer = Timer(Duration(seconds: widget.autoCloseDuration), () {
        Navigator.of(context).pop();
      });
    }
  }

  @override
  void dispose() {
    if (widget.autoClose) {
      _timer.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Dynamically calculate height if not provided
    double contentHeight = widget.height ?? 150.0;
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      padding: const EdgeInsets.all(16.0),
      height: contentHeight,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button if shown
          if (widget.showCrossButton)
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: SvgPicture.asset(
                  AppImages.crossIconBS,
                  width: 24,
                  height: 24,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),

          // Title
          MyTextPoppins(
            text: widget.title,
            fontWeight: FontWeight.w400,
            fontSize: AppSizer.fontSize18,
            textAlign: TextAlign.center,
            maxLines: 4,
          ),

          // Subtitle (if provided)
          if (widget.subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                widget.subtitle!,
                style: TextStyle(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),

          // Icon (if provided)
          if (widget.icon != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Icon(
                widget.icon,
                color: Colors.blue,
                size: 40,
              ),
            ),

          if (widget.autoClose)
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: SvgPicture.asset(
                AppImages.acceptBidIcon,
                width: 40,
                height: 40,
              ),
            ),

          // Action button (if showButton is true)
          if (widget.showButton)
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: SvgPicture.asset(AppImages.cancelIcon),
                    label: MyTextPoppins(
                      text: widget.otherButtonText!,
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColor.mainColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: width * 0.35,
                    height: height * 0.055,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      onPressed: widget.onButtonPressed,
                      child: MyTextPoppins(
                        text: widget.buttonText!,
                        color: AppColor.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
