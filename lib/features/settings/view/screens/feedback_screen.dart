import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/bottom_sheets/custom_bottom_sheet.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../controller/feedback_controller.dart';


class FeedbackScreen extends StatelessWidget {
  final FeedbackController controller = Get.put(FeedbackController());

  FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: CustomAppBar(
        title: "Give Us Feedback",
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: AppSizer.height * 0.03),
            Image.asset(
              'assets/images/feedback_vector.png',
              width: AppSizer.width,
              fit: BoxFit.contain,
            ),
            SizedBox(height: height * 0.03),
            Text(
              "Your Feedback Matters",
              style: GoogleFonts.poppins(
                fontSize: AppSizer.fontSize18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: height * 0.01),
            Text(
              "Share your thoughts on how we can improve our service.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: AppSizer.fontSize12,
                color: AppColor.textDarkGrey,
              ),
            ),
            SizedBox(height: height * 0.03),
            Obx(
                  () => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () => controller.setRating(index + 1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        children: [
                          SvgPicture.asset(
                            index < controller.selectedRating.value
                                ? 'assets/icons/star_filled.svg'
                                : 'assets/icons/star_outlined.svg',
                            height: 40,
                            width: 40,
                          ),
                          if (index == 0)
                            Text(
                              "Worst",
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                            ),
                          if (index == 4)
                            Text(
                              "Best",
                              style: GoogleFonts.poppins(fontSize: 12, color: AppColor.grey),
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              "Share your thoughts about d'clutter",
              style: GoogleFonts.poppins(
                fontSize: AppSizer.fontSize14,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: height * 0.02),
            TextField(
              maxLines: 4,
              onChanged: (value) => controller.feedbackText.value = value,
              decoration: InputDecoration(
                hintText: "Tell us more about your experience with d'clutter...",
                hintStyle: GoogleFonts.poppins(fontSize: AppSizer.fontSize12, color:AppColor.textDarkGrey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColor.grey, width: 0.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColor.grey, width: 0.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColor.mainColor),
                ),
              ),
            ),
            SizedBox(height: height * 0.04),
            ElevatedButton(
              onPressed: () => controller.submitFeedback(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.mainColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Submit Feedback",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// class FeedbackScreen extends StatefulWidget {
//   const FeedbackScreen({super.key});
//
//   @override
//   State<FeedbackScreen> createState() => _FeedbackScreenState();
// }
//
// class _FeedbackScreenState extends State<FeedbackScreen> {
//
//   int _selectedRating = 0;
//
//   void _onStarTap(int index) {
//     setState(() {
//       _selectedRating = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: "Give Us Feedback",
//         showBackButton: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const SizedBox(height: 24),
//
//             // Vector Illustration
//             Image.asset(
//               'assets/images/feedback_vector.png', // Path to your vector image
//               height: 200,
//               fit: BoxFit.contain,
//             ),
//
//             const SizedBox(height: 24),
//
//             // Feedback Title
//             Text(
//               "Your Feedback Matters",
//               style: GoogleFonts.poppins(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "Share your thoughts on how we can improve our service.",
//               textAlign: TextAlign.center,
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 color: Colors.grey,
//               ),
//             ),
//
//             const SizedBox(height: 24),
//
//             // Star Rating
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(5, (index) {
//                 return GestureDetector(
//                   onTap: () => _onStarTap(index + 1),
//                   child: SvgPicture.asset(
//                     index < _selectedRating
//                         ? 'assets/icons/star_filled.svg' // Selected star
//                         : 'assets/icons/star_outlined.svg', // Unselected star
//                     height: 40,
//                     width: 40,
//                   ),
//                 );
//               }),
//             ),
//
//             const SizedBox(height: 8),
//
//             // Rating Labels
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Worst",
//                   style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
//                 ),
//                 Text(
//                   "Best",
//                   style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 24),
//
//             // Feedback Input Field
//             TextField(
//               maxLines: 4,
//               decoration: InputDecoration(
//                 hintText:
//                     "Tell us more about your experience with d'clutter ...",
//                 hintStyle:
//                     GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: AppColor.mainColor),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 24),
//
//             // Submit Feedback Button
//             ElevatedButton(
//               onPressed: () {
//                 showModalBottomSheet(
//                   context: context,
//                   builder: (context) => CustomBottomSheet(
//                     title: "Thank You for your Feedback!!",
//                     subtitle:
//                         "We appreciate you taking the time to share your thoughts about our app. Your feedback helps us improve the experience for everyone. If you have any further suggestions, feel free to reach out!",
//                     autoClose: true,
//                     height: height * 0.3,
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColor.mainColor,
//                 minimumSize: const Size(double.infinity, 50),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: Text(
//                 "Submit Feedback",
//                 style: GoogleFonts.poppins(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }
