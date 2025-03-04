import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/features/bids/view/widgets/toggle_widget.dart';
import 'package:junk_removal_provider/features/jobs/controller/job_screen_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/bottom_sheets/custom_bottom_sheet.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../services/controller/my_services_controller.dart';
import '../../../services/view/widgets/service_cards.dart';

class UpdateServicesScreen extends StatefulWidget {
  const UpdateServicesScreen({super.key});

  @override
  State<UpdateServicesScreen> createState() => _UpdateServicesScreenState();
}

class _UpdateServicesScreenState extends State<UpdateServicesScreen> {
  final MyServicesController _controller = Get.put(MyServicesController());
  final CurrentUserController curUserController = Get.find();
  // int _selectedIndex = 0;

  final List<Map<String, String>> services = [
    {'title': 'Junk Removal', 'icon': 'assets/icons/vehicle.svg'},
    {'title': 'Commercial Junk', 'icon': 'assets/icons/commercial.svg'},
    {'title': 'House Clearance', 'icon': 'assets/icons/house.svg'},
    {'title': 'Shed Removal', 'icon': 'assets/icons/shed.svg'},
    {'title': 'Single Item', 'icon': 'assets/icons/item.svg'},
    {'title': 'Kitchen Removal', 'icon': 'assets/icons/kitchen.svg'},
    {'title': 'Garden Waste', 'icon': 'assets/icons/garden.svg'},
    {'title': 'Attic Clearance', 'icon': 'assets/icons/attic.svg'},
    {'title': 'Shed Clearout', 'icon': 'assets/icons/shed.svg'},
  ];

  // final List<Map<String, String>> skipHireServices = [
  //   {'title': '2 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
  //   {'title': '4 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
  //   {'title': '6 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
  //   {'title': '8 Cubic Yard Skip', 'icon': 'assets/icons/skip_hire.png'},
  // ];
  @override
  void initState() {
    super.initState();

    /// updating old code
    Future.microtask(() {
      var data = curUserController.providerModel.value;
      var junkServices = data?.services?.junkService ?? [];
      var skipServices = data?.services?.skipServices ?? [];

      _controller.selectedJunkServices.assignAll(junkServices);
      _controller.selectedSkipHireServices.assignAll(skipServices);

      // for (String service in junkServices) {
      //   _controller.selectedJunkServices.add(service);
      // }
      // for (String service in skipServices) {
      //   _controller.selectedSkipHireServices.add(service);
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'My Services',
        showBackButton: true,
      ),
      body: Column(
        children: [
          // Tab Bar
          // Container(
          //   margin: const EdgeInsets.all(16),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //     children: [
          //       _buildOptionButton('Junk Removal', 0),
          //       _buildOptionButton('Skip Hire', 1),
          //     ],
          //   ),
          // ),
          Expanded(child: _buildJunkTab())
          // Expanded(
          //   child: _selectedIndex == 0 ? _buildJunkTab() : _buildSkipTab(),
          // ),
          // Save Button
        ],
      ),
    );
  }

  // Widget _buildOptionButton(String label, int index) {
  //   return GestureDetector(
  //     onTap: () => setState(() => _selectedIndex = index),
  //     child: Container(
  //       height: 48,
  //       width: MediaQuery.of(context).size.width * 0.4,
  //       decoration: BoxDecoration(
  //         color: _selectedIndex == index ? AppColor.mainColor : Colors.white,
  //         borderRadius: BorderRadius.circular(12),
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.black.withOpacity(0.1),
  //             spreadRadius: 2,
  //             blurRadius: 6,
  //             offset: const Offset(0, 3),
  //           ),
  //         ],
  //       ),
  //       alignment: Alignment.center,
  //       child: Text(
  //         label,
  //         style: TextStyle(
  //           color: _selectedIndex == index ? Colors.white : Colors.black,
  //           fontWeight: FontWeight.bold,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildJunkTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 3 / 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 12,
              ),
              itemCount: services.length,
              itemBuilder: (context, index) {
                final service = services[index];
                return Obx(() {
                  return ServiceCard(
                    title: service['title']!,
                    iconPath: service['icon']!,
                    isSelected: _controller.selectedJunkServices
                        .contains(service['title']!),
                    onTap: () =>
                        _controller.toggleJunkService(service['title']!),
                    // isProfile: true,
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          // SizedBox(
          //   width: double.infinity, //
          //   child: ElevatedButton(
          //     onPressed: () async => _controller.isLoading.value
          //         ? const CircularProgressIndicator(
          //             color: AppColor.white,
          //           )
          //         : await _controller.saveSelectedServicesUpdate(context),
          //     style: ElevatedButton.styleFrom(
          //       backgroundColor: AppColor.mainColor,
          //       padding: const EdgeInsets.symmetric(vertical: 14.0),
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(8),
          //       ),
          //     ),
          //     child: MyTextPoppins(
          //       text: 'Add Services',
          //       color: Colors.white,
          //       fontSize: 16,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          // ),

          Obx(
            () => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _controller.isLoading.value
                    ? null
                    : () async =>
                        await _controller.saveSelectedServicesUpdate(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.mainColor,
                  padding: const EdgeInsets.symmetric(vertical: 14.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _controller.isLoading.value
                    ? const CircularProgressIndicator(color: AppColor.white)
                    : MyTextPoppins(
                        text: 'Add Services',
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // Widget _buildSkipTab() {
  //   return Padding(
  //     padding: const EdgeInsets.all(16.0),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         Expanded(
  //           child: GridView.builder(
  //             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //               crossAxisCount: 3,
  //               childAspectRatio: 3 / 4,
  //               crossAxisSpacing: 10,
  //               mainAxisSpacing: 12,
  //             ),
  //             itemCount: skipHireServices.length,
  //             itemBuilder: (context, index) {
  //               final skip = skipHireServices[index];
  //               return Obx(() => SkipServiceCard(
  //                 title: skip['title']!,
  //                 iconPath: skip['icon']!,
  //                 isSelected: _controller.selectedSkipHireServices
  //                     .contains(skip['title']!),
  //                 onTap: () =>
  //                     _controller.toggleSkipService(skip['title']!),
  //               ));
  //             },
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //         SizedBox(
  //           width: double.infinity,
  //           child: ElevatedButton(
  //
  //             onPressed: () async => _controller.isLoading.value ? Center(child: const CircularProgressIndicator(color: AppColor.white,)) : await _controller.saveSelectedServicesUpdate(context),
  //
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: AppColor.mainColor,
  //               padding: const EdgeInsets.symmetric(vertical: 14.0),
  //               shape: RoundedRectangleBorder(
  //                 borderRadius: BorderRadius.circular(8),
  //               ),
  //             ),
  //             child: _controller.isLoading.value
  //                 ? const CircularProgressIndicator(color: AppColor.white)
  //                 : MyTextPoppins(
  //               text: 'Add Services',
  //               color: Colors.white,
  //               fontSize: 16,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildGridContent(
      List<Map<String, String>> services, List<String> junkServices) {
    // Filter the services that exist in junkServices
    final filteredServices = services
        .where((service) => junkServices.contains(service['title']))
        .toList();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: GridView.builder(
        itemCount: filteredServices.length, // Use filtered list
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 4,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final service = filteredServices[index]; // Get from filtered list
          return ServiceCard(
            title: service['title']!,
            iconPath: service['icon']!,
            isSelected: false,
            onTap: () {},
            // isProfile: true,
          );
        },
      ),
    );
  }
}
