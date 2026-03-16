import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_images.dart';

import '../../../../utils/constants/app_sizes.dart';

// class ApplyBidCard extends StatelessWidget {
//   final String bidAmount;
//   final String iconPath;
//   final String title;
//   final String customerName;
//   final String location;
//   final String description;
//   final String date;
//   final String bidStatus; // ✅ New field for bid status
//   String? primaryButtonText;
//   // final String secondaryButtonText;
//   // final String secondaryButtonIconPath;
//   // final VoidCallback onSecondaryButtonPressed; // Callback function
//
//   ApplyBidCard({
//     super.key,
//     required this.bidAmount,
//     required this.iconPath,
//     required this.title,
//     required this.customerName,
//     required this.location,
//     required this.description,
//     required this.date,
//     required this.bidStatus, // ✅ Add to constructor
//     this.primaryButtonText,
//     // required this.secondaryButtonText,
//     // required this.secondaryButtonIconPath,
//     // required this.onSecondaryButtonPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: AppColor.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 SvgPicture.asset(iconPath, height: 24, width: 24),
//                 const SizedBox(width: 8),
//                 Text(
//                   title,
//                   style: const TextStyle(
//                       fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const Spacer(),
//                 _buildStatusChip(bidStatus), // ✅ Show bid status
//               ],
//             ),
//             const SizedBox(height: 8),
//             _buildLabelText('Customer Name : ', customerName),
//             _buildLabelText('Location : ', location),
//             _buildLabelText('Description : ', description),
//             _buildLabelText('Service Date : ', date),
//             _buildLabelText('Bid Amount : ', bidAmount),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(width: 28),
//                 // OutlinedButton.icon(
//                 //   onPressed: onSecondaryButtonPressed,
//                 //   icon: SvgPicture.asset(secondaryButtonIconPath),
//                 //   label: Text(
//                 //     secondaryButtonText,
//                 //     style: GoogleFonts.poppins(
//                 //       fontSize: 14,
//                 //       color: AppColor.white,
//                 //       fontWeight: FontWeight.w600,
//                 //     ),
//                 //   ),
//                 //   style: OutlinedButton.styleFrom(
//                 //     backgroundColor: AppColor.mainColor,
//                 //     side: BorderSide(color: AppColor.mainColor),
//                 //     shape: RoundedRectangleBorder(
//                 //       borderRadius: BorderRadius.circular(8),
//                 //     ),
//                 //   ),
//                 // ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// ✅ **Function to display bid status with color**
//   Widget _buildStatusChip(String status) {
//     Color statusColor;
//     switch (status.toLowerCase()) {
//       case "Accepted":
//         statusColor = Colors.green;
//         break;
//       case "Pending":
//         statusColor = Colors.orange;
//         break;
//       case "Rejected":
//         statusColor = Colors.red;
//         break;
//       default:
//         statusColor = Colors.grey;
//     }
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         color: statusColor.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         status.toUpperCase(),
//         style: GoogleFonts.poppins(
//           fontSize: 12,
//           fontWeight: FontWeight.bold,
//           color: statusColor,
//         ),
//       ),
//     );
//   }
//
//   /// **Reusable function for displaying labels**
//   Widget _buildLabelText(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: RichText(
//         text: TextSpan(
//           children: [
//             TextSpan(
//               text: label,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             TextSpan(
//               text: value,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.normal,
//                 color: Colors.black54,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class ApplyBidCard extends StatelessWidget {
  final String bidAmount;
  final String iconPath;
  final String title;
  final String customerName;
  final String location;
  final String description;
  final String date;
  final String bidStatus;
  String? primaryButtonText;

  ApplyBidCard({
    super.key,
    required this.bidAmount,
    required this.iconPath,
    required this.title,
    required this.customerName,
    required this.location,
    required this.description,
    required this.date,
    required this.bidStatus,
    this.primaryButtonText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 6,
            // spreadRadius: 2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 8),
                // ✅ **Title with ellipsis if too long**
                Expanded(
                  child: Text(
                    title.length > 30 ? "${title.substring(0, 30)}..." : title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildStatusChip(bidStatus), // ✅ Show bid status
              ],
            ),
            const SizedBox(height: 8),
            _buildLabelText('Customer Name : ', customerName),
            _buildLabelText('Location : ', location),
            _buildDescription('Description : ', description),
            _buildLabelText('Service Date : ', date),
            _buildLabelText('Bid Amount : ', bidAmount),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  /// ✅ **Function to display bid status with color**
  Widget _buildStatusChip(String status) {
    Color statusColor;
    switch (status.toLowerCase()) {
      case "accepted":
        statusColor = Colors.green;
        break;
      case "pending":
        statusColor = Colors.orange;
        break;
      case "rejected":
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.toUpperCase(),
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: statusColor,
        ),
      ),
    );
  }

  /// **Reusable function for displaying labels**
  Widget _buildLabelText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ✅ **Ensures description is no more than 3 lines**
  Widget _buildDescription(String label, String value) {
    String trimmedDescription = value;

    // Limit description to approximately 3 lines
    if (value.length > 100) {
      trimmedDescription = "${value.substring(0, 100)}...";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: trimmedDescription,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BidCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String customerName;
  final String location;
  final String? description;
  final String date;
  String? primaryButtonText;
  final String? price;
  final String secondaryButtonText;
  final String secondaryButtonIconPath;
  final VoidCallback onSecondaryButtonPressed;
  final bool isSkip;
  final VoidCallback onPressCancel;
  final String? eircode;
  final String? junkType;

  BidCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.customerName,
    required this.location,
    this.description,
    this.isSkip = false,
    required this.date,
    this.price,
    this.primaryButtonText,
    required this.secondaryButtonText,
    required this.secondaryButtonIconPath,
    required this.onSecondaryButtonPressed, // Pass the function
    required this.onPressCancel,
    this.eircode,
    this.junkType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 6,
            // spreadRadius: 2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                isSkip
                    ? Image.asset(
                        AppImages.skipHireIcon,
                        height: 35,
                        width: 35,
                      )
                    : SvgPicture.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 8),
                SizedBox(
                  width: AppSizer.width * 0.5,
                  child: MyTextPoppins(
                      text: title, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                MyTextPoppins(
                  text: price ?? '',
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w500,
                )
              ],
            ),
            const SizedBox(height: 8),
            _buildLabelText('Customer Name : ', customerName),
            isSkip
                ? _buildLabelText("Location : ", "$location, $eircode")
                : _buildLabelText('Location : ', location),

            isSkip
                ? _buildLabelText("Waste Type : ", "$junkType")
                : SizedBox.shrink(),

            // isSkip
            //     ? SizedBox()
            //     :
            _buildLabelText('Description : ', description ?? ''),
            _buildLabelText('Service Date : ', date),
            const SizedBox(height: 12),
            SizedBox(
              width: AppSizer.width * 0.86,
              child: OutlinedButton.icon(
                onPressed: onSecondaryButtonPressed,
                icon: SvgPicture.asset(secondaryButtonIconPath),
                label: Text(
                  secondaryButtonText,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColor.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColor.mainColor,
                  side: BorderSide(color: AppColor.mainColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //   children: [
            //     OutlinedButton.icon(
            //       onPressed: onPressCancel,
            //       icon: SvgPicture.asset(AppImages.cancelIcon),
            //       label: Text(
            //         primaryButtonText ?? "",
            //         style: GoogleFonts.poppins(
            //           fontSize: 14,
            //           color: AppColor.mainColor,
            //           fontWeight: FontWeight.w600,
            //         ),
            //       ),
            //       style: OutlinedButton.styleFrom(
            //         side: BorderSide(color: AppColor.mainColor),
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //       ),
            //     ),
            //     // const SizedBox(width: 28),
            //     OutlinedButton.icon(
            //       onPressed: onSecondaryButtonPressed,
            //       icon: SvgPicture.asset(secondaryButtonIconPath),
            //       label: Text(
            //         secondaryButtonText,
            //         style: GoogleFonts.poppins(
            //           fontSize: 14,
            //           color: AppColor.white,
            //           fontWeight: FontWeight.w600,
            //         ),
            //       ),
            //       style: OutlinedButton.styleFrom(
            //         backgroundColor: AppColor.mainColor,
            //         side: BorderSide(color: AppColor.mainColor),
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(8),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        maxLines: 2,
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String customerName;
  final String location;
  final String? description;
  final String date;
  final String? price;
  final String primaryButtonText;
  final String secondaryButtonText;
  final String secondaryButtonIconPath;
  final bool isSkip;
  final VoidCallback onComplete;
  final VoidCallback onSecondButtonPress;
  final bool isCompleted;
  final String? eircode;

  const JobCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.customerName,
    required this.location,
    this.description,
    required this.date,
    required this.primaryButtonText,
    required this.secondaryButtonText,
    required this.secondaryButtonIconPath,
    this.isSkip = false,
    this.price,
    required this.onComplete,
    required this.onSecondButtonPress,
    this.isCompleted = false,
    this.eircode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 6,
            // spreadRadius: 2,
            offset: Offset(0, 2),
          ),
        ],
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                isSkip
                    ? Image.asset(
                        AppImages.skipHireIcon,
                        height: 30,
                        width: 30,
                      )
                    : SvgPicture.asset(iconPath, height: 24, width: 24),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                MyTextPoppins(
                  text: price ?? '',
                  fontSize: AppSizer.fontSize16,
                  fontWeight: FontWeight.w500,
                )
              ],
            ),
            const SizedBox(height: 8),
            _buildLabelText('Customer Name : ', customerName),
            isSkip
                ? _buildLabelText("Location : ", "$location, $eircode")
                : _buildLabelText('Location : ', location),
            isSkip
                ? SizedBox()
                : _buildLabelText('Description : ', description ?? ''),
            _buildLabelText('Service Date : ', date),
            const SizedBox(height: 12),
            //  isSkip ?  SizedBox(
            //           width: AppSizer.width * 0.9,
            //           height: 40,
            //           child: OutlinedButton.icon(
            //             onPressed: onComplete ,
            //             icon: SvgPicture.asset(AppImages.rightTick),
            //             label: Text(
            //               "Mark as Job Complete",
            //               style: GoogleFonts.poppins(
            //                 fontSize: 14,
            //                 color: AppColor.white,
            //                 fontWeight: FontWeight.w600,
            //               ),
            //             ),
            //             style: OutlinedButton.styleFrom(
            //               backgroundColor: AppColor.mainColor,
            //               side: BorderSide(color: AppColor.mainColor),
            //               shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(8),
            //               ),
            //             ),
            //           ),
            //         ) :
            isCompleted
                ? SizedBox(
                    width: AppSizer.width * 0.9,
                    height: 40,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: SvgPicture.asset(AppImages.tickIcon),
                      label: Text(
                        "Job Completed",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColor.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColor.mainColor,
                        side: BorderSide(color: AppColor.mainColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: isSkip
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.spaceEvenly,
                    children: [
                      isSkip
                          ? SizedBox()
                          : OutlinedButton.icon(
                              onPressed: () {
                                onSecondButtonPress();
                              },
                              icon: SvgPicture.asset(
                                AppImages.editIcon,
                                color: AppColor.mainColor,
                              ),
                              label: Text(
                                primaryButtonText,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: AppColor.mainColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: AppColor.mainColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                      isSkip
                          ? SizedBox(
                              width: AppSizer.width * 0.8,
                              child: OutlinedButton.icon(
                                onPressed: onComplete,
                                icon: SvgPicture.asset(AppImages.rightTick),
                                label: Text(
                                  secondaryButtonText,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: AppColor.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: AppColor.mainColor,
                                  side: BorderSide(color: AppColor.mainColor),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            )
                          : OutlinedButton.icon(
                              onPressed: onComplete,
                              icon: SvgPicture.asset(AppImages.rightTick),
                              label: Text(
                                secondaryButtonText,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: AppColor.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColor.mainColor,
                                side: BorderSide(color: AppColor.mainColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                      // const Spacer(),
                      // SizedBox(
                      //   width: AppSizer.width * 0.86,
                      //   height: 40,
                      //   child: OutlinedButton.icon(
                      //     onPressed: onComplete,
                      //     icon: SvgPicture.asset(AppImages.rightTick),
                      //     label: Text(
                      //       secondaryButtonText,
                      //       style: GoogleFonts.poppins(
                      //         fontSize: 14,
                      //         color: AppColor.white,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //     style: OutlinedButton.styleFrom(
                      //       backgroundColor: AppColor.mainColor,
                      //       side: BorderSide(color: AppColor.mainColor),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
