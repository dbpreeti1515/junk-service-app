import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/edit_bid_price_screen.dart';

import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_images.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../bids/view/screen/place_bid_screen.dart';
import '../../../bids/view/widgets/bid_card.dart';
import '../../../bids/view/widgets/toggle_widget.dart';
import '../../controller/my_completed_jobs_controller.dart';

class MyCompletedJobs extends StatelessWidget {
  MyCompletedJobs({super.key});

  final MyCompletedJobController controller =
      Get.put(MyCompletedJobController());

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: const Color(0xFF00ACC1),
      backgroundColor: Colors.white,
      onRefresh: () async {
        await controller.fetchCompletedAndRatedJobs();
        // await controller.fetchSkipJobs();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: "My Completed Jobs",
          showBackButton: true,
        ),
        body: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Obx(() {
                    return ToggleWidget(
                      isFirstOptionSelected: controller.showSkipDetails.value,
                      onToggle: (value) =>
                          controller.showSkipDetails.value = value,
                      firstOptionText: 'Junk Removal',
                      secondOptionText: 'Skip Hire',
                    );
                  }),
                ],
              ),
            ),
            Obx(() {
              return Expanded(
                child: controller.showSkipDetails.value
                    ? _buildJunkRemovalList()
                    : _buildSkipHireList(),
              );
            })
          ],
        ),
      ),
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList() {
    return controller.isLoading.value
        ? ListView.builder(
            itemCount: 2,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomShimmer(
                height: AppSizer.height * 0.275,
                width: AppSizer.width * 0.95,
                borderRadius: 12,
              ),
            ),
          )
        : controller.completedJobs.isEmpty
            ? Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.trash_circle_fill,
            size: 50,
            color: Colors.grey,
          ),
          MyTextPoppins(
            text: "No Junk requests available",
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ],
      ),
    )
            : ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: controller.completedJobs.length,
                itemBuilder: (context, index) {
                  var jobData = controller.completedJobs[index];
                  var junkRequestId = jobData.junkRequestId ?? '';
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => EditBidPriceScreen(
                          jobs: jobData,
                          bidedAmount: null,
                      isFromCompleted: true,));
                    },
                    child: JobCard(
                      // onTap: () {
                      //   controller.setSelectedBid(jobData);
                      //   Get.toNamed(AppRouter.myCompletedJobDetails);
                      // },
                      isCompleted: true,
                      iconPath: 'assets/icons/furniture_icon.svg',
                      title: jobData.junkType?.capitalize ?? '',
                      customerName:
                          jobData.acceptedBid?.companyName?.capitalize ?? '',
                      location: jobData.location?.capitalize ?? '',
                      description: jobData.description?.capitalizeFirst ?? '',
                      date: jobData.serviceDate ?? '',
                      price: "€${jobData.acceptedBid?.bidAmount}",
                      primaryButtonText: 'Cancel',
                      secondaryButtonText: 'Job Complete',
                      secondaryButtonIconPath: AppImages.rightTick,
                      onSecondButtonPress: () {},
                      onComplete: () {},
                      isSkip: false,
                    ),
                  );
                },
              );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return Container(
      child: Text('skipppppppppppppppp'),
    );

    // controller.isLoading.value
    //   ? ListView.builder(
    //       itemCount: 2,
    //       itemBuilder: (context, index) => Padding(
    //         padding: const EdgeInsets.all(16.0),
    //         child: CustomShimmer(
    //           height: AppSizer.height * 0.275,
    //           width: AppSizer.width * 0.95,
    //           borderRadius: 12,
    //         ),
    //       ),
    //     )
    //   : controller.skipModel.isEmpty
    //       ? Center(
    //           child: MyTextPoppins(
    //               text: "No Skip available",
    //               fontSize: 16,
    //               fontWeight: FontWeight.w600,
    //               color: Colors.grey),
    //         )
    //       : ListView.builder(
    //           padding: const EdgeInsets.all(16),
    //           itemCount: controller.skipModel.length,
    //           itemBuilder: (context, index) {
    //             final skipData = controller.skipModel[index];
    //             return GestureDetector(
    //               onTap: () {
    //                 controller.setSelectedSkipBid(skipData);
    //                 Get.toNamed(AppRouter.skipJobDetails);
    //               },
    //               child: JobCard(
    //                 isPng: true,
    //                 isSkip: true,
    //                 iconPath: AppImages.skipHireIcon,
    //                 title: skipData.skipSize ?? '',
    //                 customerName:
    //                     skipData.acceptedBid?.companyName?.capitalize ?? '',
    //                 location:
    //                     skipData.address?.capitalize ?? 'Dublin, Ireland',
    //                 date: skipData.serviceDate ?? '',
    //                 price: "€${skipData.acceptedBid?.bidAmount}" ?? '',
    //                 primaryButtonText: 'Cancel',
    //                 secondaryButtonText: 'Job Complete',
    //                 secondaryButtonIconPath: AppImages.rightTick,
    //                 onPayment: () {
    //                   print('Rating Bottom Sheet Opened');
    //                 },
    //                 onRating: () {},
    //               ),
    //             );
    //           },
    //         );
  }
}
