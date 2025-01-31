import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/utils/components/bottom_nav/custom_bottom_nav.dart';

import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../auth/model/provider_model.dart';
import '../../model/static_data/bid_sample_data.dart';
import '../widgets/bid_card.dart';

class BidsScreen extends StatefulWidget {
  const BidsScreen({super.key});

  @override
  State<BidsScreen> createState() => _BidsScreenState();
}

class _BidsScreenState extends State<BidsScreen> {
  int _selectedIndex =
      0; // Track the selected option (0 for Junk Removal, 1 for Skip Hire)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Bids",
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
              ],
            ),
          ),
          Expanded(
            child: _selectedIndex == 0
                ? _buildJunkRemovalList()
                : _buildSkipHireList(),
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
  Widget _buildJunkRemovalList() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('junk_requests').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text("No Junk Removal Requests Found"));
        }

        var junkRemovalBids = snapshot.data!.docs.map((doc) {
          return BidModelClass.fromJson(doc.data() as Map<String, dynamic>,doc.id);
        }).toList();

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: junkRemovalBids.length,
          itemBuilder: (context, index) {
            var bid = junkRemovalBids[index];
            return BidCard(
              iconPath: 'assets/icons/furniture_icon.svg',
              title: bid.junkType ?? 'Unknown Junk',
              customerName: bid.userName ?? 'Unknown User',
              location: bid.location ?? 'Unknown Location',
              description: bid.description ?? 'No Description',
              date: bid.serviceDate ?? 'Unknown Date',
              primaryButtonText: 'Cancel',
              secondaryButtonText: 'Place Bid',
              secondaryButtonIconPath: 'assets/icons/place_bid.svg',
              onSecondaryButtonPressed: () {
                // Navigate to PlaceBidScreen with selected bid
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceBidScreen(bid: bid),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  // Skip Hire List
  Widget _buildSkipHireList() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: skipHireBids.length,
      itemBuilder: (context, index) {
        final bid = skipHireBids[index];
        return BidCard(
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
          onSecondaryButtonPressed: () {
            // Navigate to PlaceBidScreen with selected bid
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => PlaceBidScreen(bid: bid),
            //   ),
            // );
          },
        );
      },
    );
  }
}
