import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/view/widgets/toggle_widget.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../bids/model/static_data/bid_sample_data.dart';
import '../../../bids/view/widgets/bid_card.dart';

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
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: junkRemovalBids.length,
      itemBuilder: (context, index) {
        final bid = junkRemovalBids[index];
        return JobCard(
          iconPath:
              'assets/icons/furniture_icon.svg', // Update with actual SVG path
          title: bid['title']!,
          customerName: bid['customerName']!,
          location: bid['location']!,
          description: bid['description']!,
          date: bid['date']!,
          primaryButtonText: 'Cancel',
          secondaryButtonText: 'Job Complete',
          secondaryButtonIconPath:
              'assets/icons/place_bid.svg', // SVG for secondary button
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
