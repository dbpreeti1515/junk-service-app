import 'package:flutter/material.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';


class AddressCard extends StatelessWidget {
  final VoidCallback onTap;
  final String address;
  const AddressCard({
    super.key,
    required this.onTap,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.007),
        padding: EdgeInsets.symmetric(
          vertical: height * 0.015,
          horizontal: width * 0.035,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.02),
          color: AppColor.containerGreyBg,
        ),
        child: Row(
          children: [
            Icon(
              Icons.share_location,
              size: width * 0.06,
            ),
            SizedBox(width: width * 0.02),
            SizedBox(
              width: width * 0.7,
              child: MyTextPoppins(
                text: address,
                color: AppColor.black.withOpacity(0.8),
                fontSize: width * 0.03,
                height: 1.6,
                maxLines: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
