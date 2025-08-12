import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/features/bids/view/skip_flow/placed_skip_bid.dart';
import 'package:junk_removal_provider/features/bids/view/widgets/toggle_widget.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/edit_bid_price_screen.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../auth/model/provider_model.dart';
import '../../../bids/model/skip_model_class.dart';
import '../../../bids/view/screen/place_bid_screen.dart';
import '../../../bids/view/widgets/bid_card.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final JobScreenController controller = Get.put(JobScreenController());
  final CurrentUserController currentUserController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            title: "My Jobs",
            showBackButton: false,
          ),
          body: Column(
            children: [
              // Custom Tab Bar Replacement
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
                  }
                ) ,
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
    final dashboardController = Get.find<DashboardController>();
    String providerId =  dashboardController.providerModel.value?.authInfo?.userId ?? "";

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('junk_requests').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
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
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  CupertinoIcons.archivebox_fill,
                  size: 50,
                  color: Colors.grey,
                ),
                MyTextPoppins(
                  text: "No Junk Removal Requests Found",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ],
            ),
          );
        }

        List<MyJobsModel> junkRequests = snapshot.data!.docs
            .map((doc) {
              final Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

              if (data == null) return null;
              return MyJobsModel.fromJson(data);
            })
            .whereType<MyJobsModel>()
            .toList();

        // ✅ Filter only accepted bids where the logged-in provider is assigned
        List<MyJobsModel> acceptedBids = junkRequests.where((junkRequest) {
          if (junkRequest.acceptedBid != null) {
            String? acceptedProviderId = junkRequest.acceptedBid!.providerId; // Accessing property correctly
            bool isStatusCompleted = junkRequest.status?.toLowerCase() == 'completed';
            return acceptedProviderId == providerId && !isStatusCompleted;
          }
          return false;
        }).toList();

        if (acceptedBids.isEmpty) {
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
          itemCount: acceptedBids.length,
          itemBuilder: (context, index) {
            var job = acceptedBids[index];

            // // ✅ Extracting provider's specific bid
            // var providerBid = job.placedBids.firstWhere(
            //       (bid) => bid['providerId'] == providerId,
            //   orElse: () => {}, // If no bid is found, return an empty map
            // );
            //
            // if (providerBid.isEmpty) {
            //   return SizedBox(); // No bid found for this provider
            // }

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
                print(  '....in my jobs JOB COMPLETED button pressed');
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
                }
            );
          },
        );
      },
    );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    // final skipRequests =
    //     currentUserController.providerModel.value?.skipRequests ?? [];
    // return skipRequests.isEmpty

    final dashboardController = Get.find<DashboardController>();
    String providerId =
        dashboardController.providerModel.value?.authInfo?.userId ?? "";

    return StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance.collection('skipRequests').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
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
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.bin_xmark_fill,
                    size: 50,
                    color: Colors.grey,
                  ),
                  MyTextPoppins(
                    text: "No Skip Hire Requests Found",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ],
              ),
            );
          }

          List<SkipModelClass> junkRequests = snapshot.data!.docs
              .map((doc) {
                final Map<String, dynamic>? data =
                    doc.data() as Map<String, dynamic>?;

                if (data == null) return null;
                return SkipModelClass.fromJson(data, doc.id);
              })
              .whereType<SkipModelClass>()
              .toList();

          // ✅ Filter only accepted bids where the logged-in provider is assigned
          List<SkipModelClass> acceptedBids = junkRequests.where((junkRequest) {
            if (junkRequest.acceptedBid != null) {
              var acceptedProviderId = junkRequest.acceptedBid!["providerId"];

              return acceptedProviderId == providerId;
            }
            return false;
          }).toList();

          if (acceptedBids.isEmpty) {
            return  Center(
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

          return acceptedBids.isEmpty
              ? const Center(
                  child: MyTextPoppins(
                      text: "No Accepted Skip Found",
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: acceptedBids.length,
                  itemBuilder: (context, index) {
                    final skipData = acceptedBids[index];

                    // var notes = acceptedBids[index].acceptedBid?["notes"];
                    var bidAmount =
                        acceptedBids[index].acceptedBid?["bidAmount"];
                    return GestureDetector(
                      onTap: () {
                        Get.to(() => PlacedSkipBid(
                            skip: skipData,
                            // addedNotes: notes,
                            bidedAmount: bidAmount));
                      },
                      child: JobCard(
                        isSkip: true,
                        iconPath: ('assets/icons/shed.svg'),
                        title: skipData.skipSize?.capitalize ?? 'Unknown Skip',
                        customerName:
                            skipData.name?.capitalize ?? 'Unknown Skip',
                        location:
                            skipData.address?.capitalizeFirst ?? 'Unknown Skip',
                        date: skipData.serviceDate ?? 'Unknown Skip',
                        // price: skipData.bidamount ?? 'Unknown Skip',
                        price: "€$bidAmount",
                        primaryButtonText: 'Cancel',
                        secondaryButtonText: 'Job Completed',
                        secondaryButtonIconPath: 'assets/icons/accept_bid.svg',
                        onComplete: () {
                          showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return CustomBottomSheet(
                                  title:
                                      "You are about to accept ${skipData.name}'s skip hire request for ${skipData.bidamount}.\n Do you want to proceed?",
                                  showButton: true,
                                  otherButtonText: "Cancel",
                                  buttonText: "Accept",
                                  onButtonPressed: () {},
                                  showCrossButton: true,
                                  height: AppSizer.height * 0.3,
                                  autoClose: false,
                                );
                              });
                        },
                        onSecondButtonPress: (){},
                      ),
                    );
                  },
                );
        });
  }
}


