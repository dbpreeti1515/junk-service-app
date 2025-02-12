import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/view/widgets/toggle_widget.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../auth/model/provider_model.dart';
import '../../../bids/model/static_data/bid_sample_data.dart';
import '../../../bids/view/widgets/bid_card.dart';
import '../../../dashboard/controller/dashboard_controller.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final JobScreenController controller = Get.put(JobScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                JobToggleWidget(controller: controller),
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
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList() {
    final dashboardController = Get.find<DashboardController>();
    String providerId = dashboardController.providerModel.value?.authInfo?.userId ?? "";

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('junk_requests').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No Junk Removal Requests Found"));
        }

        List<MyJobsModel> junkRequests = snapshot.data!.docs.map((doc) {
          final Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

          if (data == null) return null;
          return MyJobsModel.fromJson(data);
        }).whereType<MyJobsModel>().toList();

        // ✅ Filter only accepted bids where the logged-in provider is assigned
        List<MyJobsModel> acceptedBids = junkRequests.where((junkRequest) {
          if (junkRequest.acceptedBid != null) {
            String? acceptedProviderId = junkRequest.acceptedBid!.providerId; // Accessing property correctly
            return acceptedProviderId == providerId;
          }
          return false;
        }).toList();


        if (acceptedBids.isEmpty) {
          return const Center(child: Text("No Accepted Jobs Found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(14),
          itemCount: acceptedBids.length,
          itemBuilder: (context, index) {
            var job = acceptedBids[index];

            return JobCard(
              iconPath: 'assets/icons/furniture_icon.svg',
              title: job.junkType ?? 'Unknown Junk',
              customerName: job.userName ?? 'Unknown User',
              location: job.location ?? 'Unknown Location',
              description: job.description ?? 'No Description',
              date: job.serviceDate ?? 'Unknown Date',
              primaryButtonText: 'Cancel',
              secondaryButtonText: 'Job Complete',
              secondaryButtonIconPath: 'assets/icons/place_bid.svg',
            );
          },
        );
      },
    );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: skipHireBids.length,
      itemBuilder: (context, index) {
        final bid = skipHireBids[index];
        return JobCard(
          iconPath: ('assets/icons/shed.svg'),
          title: bid['title']!,
          customerName: bid['customerName']!,
          location: bid['location']!,
          description: bid['description']!,
          date: bid['date']!,
          primaryButtonText: 'Cancel',
          secondaryButtonText: 'Accept Skip',
          secondaryButtonIconPath:
              'assets/icons/accept_bid.svg', // SVG for secondary button
        );
      },
    );
  }
}
