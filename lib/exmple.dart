//
// //////////////////////////////
// myservices-screen
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
// import 'package:junk_removal_provider/utils/constants/app_colors.dart';
//
// import '../../../../utils/routing/router.dart';
// import '../widgets/service_cards.dart';
//
// class MyServicesScreen extends StatefulWidget {
//   const MyServicesScreen({super.key});
//
//   @override
//   State<MyServicesScreen> createState() => _MyServicesScreenState();
// }
//
// class _MyServicesScreenState extends State<MyServicesScreen> {
//   int _selectedIndex = 0;
//
//   final List<Map<String, String>> services = [
//     {'title': 'Junk Removal', 'icon': 'assets/icons/vehicle.svg'},
//     {'title': 'Commercial Junk Removal', 'icon': 'assets/icons/commercial.svg'},
//     {'title': 'House Clearance', 'icon': 'assets/icons/house.svg'},
//     {'title': 'Shed Removal', 'icon': 'assets/icons/shed.svg'},
//     {'title': '   Single Item', 'icon': 'assets/icons/item.svg'},
//     {'title': 'Kitchen Removal', 'icon': 'assets/icons/kitchen.svg'},
//     {'title': 'Garden Waste', 'icon': 'assets/icons/garden.svg'},
//   ];
//
//   final List<Map<String, String>> skipHireServices = [
//     {'title': '2 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
//     {'title': '4 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
//     {'title': '6 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
//     {'title': '8 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
//   ];
//
//   late List<bool> selectedServices;
//   late List<bool> selectedSkipHireServices;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedServices = List<bool>.filled(services.length, false);
//     selectedSkipHireServices = List<bool>.filled(skipHireServices.length, false);
//   }
//
//   void toggleSelection(int index) {
//     setState(() {
//       selectedServices[index] = !selectedServices[index];
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'My Services',
//         showBackButton: true,
//       ),
//       body: Column(
//         children: [
//           // Custom Tab Bar Replacement
//           Container(
//             margin: const EdgeInsets.all(16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildOptionButton(
//                   context,
//                   label: 'Junk Removal',
//                   isSelected: _selectedIndex == 0,
//                   onTap: () => setState(() => _selectedIndex = 0),
//                 ),
//                 _buildOptionButton(
//                   context,
//                   label: 'Skip Hire',
//                   isSelected: _selectedIndex == 1,
//                   onTap: () => setState(() => _selectedIndex = 1),
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             child: _selectedIndex == 0 ? _buildJunkTab() : _buildSkipTab(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildOptionButton(BuildContext context,
//       {required String label,
//       required bool isSelected,
//       required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 48,
//         width: MediaQuery.of(context).size.width * 0.4,
//         decoration: BoxDecoration(
//           color: isSelected ? AppColor.mainColor : Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               spreadRadius: 2,
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         alignment: Alignment.center,
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildJunkTab() {
//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//
//           Expanded(
//             child: GridView.builder(
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 childAspectRatio: 3 / 4,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 12,
//               ),
//               itemCount: services.length,
//               itemBuilder: (context, index) {
//                final service = services[index];
//                        return Obx(() => ServiceCard(
//                              title: service['title']!,
//                              iconPath: service['icon']!,
//                              isSelected:
//                                  _controller.selectedJunkServices.contains(service['title']!),
//                              onTap: () => _controller.toggleJunkService(service['title']!),
//                            ));
//               },
//             ),
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () async => await _controller.saveSelectedServices(),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColor.mainColor,
//                 padding: const EdgeInsets.symmetric(vertical: 14.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: Text(
//                 'Add Services',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSkipTab() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const SizedBox(height: 16),
//           Text(
//             'Skip Hire',
//             style: GoogleFonts.poppins(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: AppColor.mainColor,
//             ),
//           ),
//           const Divider(color: AppColor.mainColor, thickness: 1),
//           const SizedBox(height: 16),
//           Expanded(
//             child: GridView.builder(
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 childAspectRatio: 3 / 4,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 12,
//               ),
//               itemCount: skipHireServices.length,
//               itemBuilder: (context, index) {
//                 final skip = skipHireServices[index];
//                         return Obx(() => SkipServiceCard(
//                               title: skip['title']!,
//                               iconPath: skip['icon']!,
//                               isSelected:
//                                   _controller.selectedSkipHireServices.contains(skip['title']!),
//                               onTap: () => _controller.toggleSkipService(skip['title']!),
//                             ));
//               },
//             ),
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {
//                 onPressed: () async => await _controller.saveSelectedServices(),
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColor.mainColor,
//                 padding: const EdgeInsets.symmetric(vertical: 14.0),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: Text(
//                 'Add Services',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }
// }
//
//   /////
//



// Stream<List<BidModelClass>> fetchJunkRemovalBids(String providerId) {
//   var provider = currentUserController.providerModel.value;
//   double providerLat = provider?.coordinates?.latitude ?? 0.0;
//   double providerLon = provider?.coordinates?.longitude ?? 0.0;
//   double radius = provider?.businessInfo?.radius ?? 0.0; // Radius in km
//
//   if (providerLat == 0.0 || providerLon == 0.0 || radius == 0.0) {
//     return Stream.value([]); // Return empty stream if data is invalid
//   }
//
//   return FirebaseFirestore.instance
//       .collection('junk_requests')
//       .snapshots()
//       .map((snapshot) {
//     var bids = snapshot.docs.map((doc) {
//       return BidModelClass.fromJson(doc.data() as Map<String, dynamic>, doc.id);
//     }).toList();
//
//     return bids.where((bid) {
//       double userLat = bid.userLocation['latitude'];
//       double userLon = bid.userLocation['longitude'];
//
//       // Calculate the distance between the provider and the user
//       double distance = calculateDistance(providerLat, providerLon, userLat, userLon);
//
//       // Check if the user's location is within the provider's radius
//       bool isWithinRadius = distance <= radius;
//
//       // Filtering logic based on the radius and other conditions
//       bool alreadyBid = bid.placedBids.any((b) => b['providerId'] == providerId) ?? false;
//       bool bidAccepted = bid.acceptedBid != null && bid.acceptedBid!['providerId'] != providerId;
//       bool bidStatusAccepted = bid.status?.toLowerCase() == "accepted";
//
//       return isWithinRadius && !alreadyBid && !bidAccepted && !bidStatusAccepted;
//     }).toList();
//   });
// }
//
