import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart'; 
import 'package:junk_removal_provider/features/bids/view/widgets/toggle_widget.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/edit_bid_price_screen.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../bids/view/widgets/bid_card.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class JobsScreen extends StatefulWidget {
  final String? origin;
  const JobsScreen({super.key, this.origin});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final JobScreenController controller = Get.put(JobScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchJobs();
    });
  }

  void _fetchJobs() {
    final dashboardController = Get.find<DashboardController>();
    String providerId =
        dashboardController.providerModel.value?.authInfo?.userId ?? "";
    if (providerId.isNotEmpty) {
      var provider = currentUserController.providerModel.value;
      if (provider?.serviceType == "Both") {
        controller.fetchAllAcceptedJobs(providerId);
      } else if (provider?.serviceType == "Junk Removal") {
        controller.fetchAcceptedJunkRemovalJobs(providerId);
      } else if (provider?.serviceType == "Skip Hire") {
        controller.fetchAcceptedSkipJobs(providerId);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var provider = currentUserController.providerModel.value;
    String providerId = provider?.authInfo?.userId ?? "";
    return Stack(
      children: [
        Scaffold(
            appBar: CustomAppBar(
              title: "My Jobs",
              showBackButton: widget.origin == 'jobInProgress' ? true : false,
            ),
            body: provider?.serviceType == "Both"
                ? Column(
                    children: [
                      // Custom Tab Bar Replacement
                      Container(
                        margin: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Obx(() {
                              return ToggleWidget(
                                isFirstOptionSelected:
                                    controller.showSkipDetails.value,
                                onToggle: (value) async {
                                  controller.showSkipDetails.value = value;
                                  if (value) {
                                    controller.fetchAcceptedJunkRemovalJobs(
                                        providerId);
                                  } else {
                                    controller
                                        .fetchAcceptedSkipJobs(providerId);
                                  }
                                },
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
                  )
                : Column(
                    children: [
                      MyTextPoppins(
                          text: provider?.serviceType == "Junk Removal"
                              ? 'Junk Removal'
                              : "Skip Hire",
                          color: AppColor.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      Obx(() {
                        return Expanded(
                            child: provider?.serviceType == "Junk Removal"
                                ? _buildJunkRemovalList()
                                : _buildSkipHireList());
                      }),
                    ],
                  )),
        Obx(() => controller.isLoading.value
            ? Container(
                width: AppSizer.width,
                height: AppSizer.height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainColor,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList() {
    return Obx(() {
      if (controller.isJunkRemovalLoading.value) {
        return ListView.builder(
          itemCount: 2,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomShimmer(
              height: AppSizer.height * 0.275,
              width: AppSizer.width * 0.95,
              borderRadius: 12,
            ),
          ),
        );
      }

      if (controller.acceptedJunkRemovalJobs.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.trash_circle_fill,
                size: 50,
                color: Colors.grey,
              ),
              MyTextPoppins(
                text: "No Accepted Requests Found",
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: controller.acceptedJunkRemovalJobs.length,
        itemBuilder: (context, index) {
          var job = controller.acceptedJunkRemovalJobs[index];

          final dashboardController = Get.find<DashboardController>();
          String providerId =
              dashboardController.providerModel.value?.authInfo?.userId ?? "";
          bool isCompleted = job.markedCompleted?.contains(providerId) ?? false;

          return JobCard(
              isCompleted: isCompleted,
              iconPath: 'assets/icons/furniture_icon.svg',
              title: job.junkType?.capitalize ?? 'Unknown Junk',
              customerName: job.userName?.capitalize ?? 'Unknown User',
              location: job.location?.capitalize ?? 'Unknown Location',
              description: job.description?.capitalizeFirst ?? 'No Description',
              date: job.serviceDate ?? 'Unknown Date',
              price: "€${job.acceptedBid?.bidAmount}",
              primaryButtonText: 'Edit Price',
              secondaryButtonText: 'Job Complete',
              secondaryButtonIconPath: 'assets/icons/place_bid.svg',
              onComplete: () {
                print('....in my jobs JOB COMPLETED button pressed');
                showModalBottomSheet(
                  context: context,
                  builder: (contextt) => CustomBottomSheet(
                    title:
                        "You are about to mark complete on ${job.userName}'s request for €${job.acceptedBid?.bidAmount}. Do you want to proceed?",
                    showButton: true,
                    otherButtonText: "Cancel",
                    buttonText: "Accept",
                    onButtonPressed: () async {
                      Navigator.pop(contextt);
                      print('.....job bottom sheet button pressed for accept');
                      controller.markJobAsCompleted(job.junkRequestId ?? '');
                    },
                    showCrossButton: true,
                    height: AppSizer.height * 0.33,
                    autoClose: false,
                  ),
                );
              },

              // On Edit press
              onSecondButtonPress: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditBidPriceScreen(
                      jobs: job, bidedAmount: job.acceptedBid?.bidAmount,
                      // addedNotes: null
                    ),
                  ),
                );
              });
        },
      );
    });
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return Obx(() {
      if (controller.isSkipLoading.value) {
        return ListView.builder(
          itemCount: 2,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomShimmer(
              height: AppSizer.height * 0.275,
              width: AppSizer.width * 0.95,
              borderRadius: 12,
            ),
          ),
        );
      }

      if (controller.acceptedSkipJobs.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.trash_circle_fill,
                size: 50,
                color: Colors.grey,
              ),
              MyTextPoppins(
                text: "No Accepted Requests Found",
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: controller.acceptedSkipJobs.length,
        itemBuilder: (context, index) {
          final skipData = controller.acceptedSkipJobs[index]; 
          var bidAmount = skipData.acceptedBid?.bidAmount; 
          var providerId = currentUserController.providerModel.value?.authInfo?.userId;
           bool isCompleted = skipData.markedCompleted?.contains(providerId) ?? false;
           print("-----value of isCompleted $isCompleted");
          return 
              //   onTap: () {
              //     Get.to(() => PlacedSkipBid(
              //         skip: skipData,
              //         // addedNotes: notes,
              //         bidedAmount: bidAmount,
              //         origin: 'jobs'));
              //   },
              JobCard(
                isCompleted: isCompleted,
            onSecondButtonPress: () {},
            isSkip: true,
            iconPath: ('assets/icons/shed.svg'),
            title: skipData.skipSize?.capitalize ?? 'Unknown Skip',
            customerName: skipData.name?.capitalize ?? 'Unknown Skip',
            location: skipData.address?.capitalizeFirst ?? 'Unknown Skip',
            date: skipData.serviceDate ?? 'Unknown Skip',
            eircode: skipData.eircode ?? 'Unknown Skip',
            price: "€$bidAmount",
            primaryButtonText: 'Cancel',
            secondaryButtonText: 'Mark as Job Completed',
            secondaryButtonIconPath: 'assets/icons/accept_bid.svg',
            onComplete: () {
              showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return CustomBottomSheet(
                      title:
                          "You are about to accept ${skipData.name}'s Skip Hire Request for $bidAmount .\n Do you want to proceed?",
                      showButton: true,
                      otherButtonText: "Cancel",
                      buttonText: "Accept",
                      onButtonPressed: () async {
                        Navigator.pop(context);
                        await controller.markSkipJobAsCompleted(skipData.skipRequestId ?? '');
                      },
                      showCrossButton: true,
                      height: AppSizer.height * 0.3,
                      autoClose: false,
                    );
                  });
            },
          );
        },
      );
    });
  }
}
