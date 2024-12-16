import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';

class CustomBottomSheet extends StatefulWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final bool showButton;
  final bool showCrossButton;
  final bool autoClose;
  final int autoCloseDuration;
  final double? height;
  final double? width;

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
    this.width,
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
    double contentWidth = widget.width ?? 150.0;

    return Container(
      padding: const EdgeInsets.all(16.0),
      height: contentHeight,
      width: contentWidth,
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
                  AppImages.crossIcon,
                  width: 24,
                  height: 24,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),

          // Title
          Text(
            widget.title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            textAlign: TextAlign.center,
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
                AppImages.successIcon,
                width: 40,
                height: 40,
              ),
            ),

          // Action button (if showButton is true)
          if (widget.showButton)
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: ElevatedButton(
                onPressed: widget.onButtonPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.mainColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Accept Bid",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
