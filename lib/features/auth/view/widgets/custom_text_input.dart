import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

class CustomTextInput extends StatelessWidget {
  final String hintText;
  final String svgPath;
  final TextEditingController? controller;
  final bool isEmail;
  final bool isNumeric;
  final String? Function(String?)? validator; 

  const CustomTextInput({
    super.key,
    required this.hintText,
    required this.svgPath,
    this.controller,
    this.isEmail = false,
    this.isNumeric = false, // Default to false
    this.validator, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12.0),
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            svgPath,
            width: 24.0,
            height: 24.0,
          ),
          const SizedBox(width: 8.0),
          Container(
            width: 1.0,
            height: 28.0,
            color: Colors.black,
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: isNumeric
                  ? TextInputType.number
                  : isEmail
                      ? TextInputType.emailAddress
                      : TextInputType.text,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(color: AppColor.grey),
                border: InputBorder.none,
              ),
              validator: validator,
            ),
          ),
        ],
      ),
    );
  }
}
