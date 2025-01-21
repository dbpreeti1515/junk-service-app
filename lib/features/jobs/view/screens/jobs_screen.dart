import 'package:flutter/material.dart';
import 'package:junk_removal_provider/utils/components/bottom_nav/custom_bottom_nav.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';

import '../../../../utils/constants/app_colors.dart';
import '../../../bids/model/static_data/bid_sample_data.dart';
import '../../../bids/view/widgets/bid_card.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                _buildOptionButton(
                  context,
                  label: 'Junk Removal',
                  isSelected: _selectedIndex == 0,
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                _buildOptionButton(
                  context,
                  label: 'Skip Hire',
                  isSelected: _selectedIndex == 1,
                  onTap: () => setState(() => _selectedIndex = 1),
                ),

                // ToggleDetails()
              ],
            ),
          ),
          Expanded(
            child: _selectedIndex == 0
                ? _buildJunkRemovalList1()
                : _buildSkipHireList1(),
          ),
        ],
      ),
      // bottomNavigationBar: CustomBottomNavBar(),
    );
  }

  // Option Button Builder
  Widget _buildOptionButton(BuildContext context,
      {required String label,
      required bool isSelected,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        width: MediaQuery.of(context).size.width * 0.4,
        decoration: BoxDecoration(
          color: isSelected ? AppColor.mainColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Junk Removal List
  Widget _buildJunkRemovalList1() {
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
  Widget _buildSkipHireList1() {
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





class ToggleDetails extends StatelessWidget {
  // final FlatPersonalProfileController controller;

  const ToggleDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;


      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            // onTap: () => controller.showFlatDetails.value = true ,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: screenWidth * 0.08),
              decoration: BoxDecoration(
                color:  Colors.white, //controller.showFlatDetails.value ? Theme.of(context).primaryColor :
                borderRadius: BorderRadius.only(topLeft: Radius.circular(2), bottomLeft: Radius.circular(2)),
                border: Border.all(color: Theme.of(context).primaryColor),
              ),
              child: Text(
                "Flat Details",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: screenWidth * 0.041,
                  color:  Theme.of(context).primaryColor,  //controller.showFlatDetails.value ? Colors.white :
                ),
              ),
            ),
          ),
          GestureDetector(
            // onTap: () => controller.showFlatDetails.value = false,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: screenWidth * 0.08),
              decoration: BoxDecoration(
                color:  Colors.white , // Theme.of(context).primaryColor,   // controller.showFlatDetails.value ?
                borderRadius: BorderRadius.only(topRight: Radius.circular(2), bottomRight: Radius.circular(2)),
                border: Border.all(color: Theme.of(context).primaryColor),
              ),
              child: Text(
                "Personal Details",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: screenWidth * 0.041,
                  color: Theme.of(context).primaryColor   //  controller.showFlatDetails.value ? Theme.of(context).primaryColor : Colors.white,
                ),
              ),
            ),
          ),
        ],
      );

  }
}
