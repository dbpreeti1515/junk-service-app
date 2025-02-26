import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/view/widgets/auth_button.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../controller/my_services_controller.dart';
import '../widgets/service_cards.dart';

class MyServicesScreen extends StatefulWidget {
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> {
  final MyServicesController _controller = Get.put(MyServicesController());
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
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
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
              // Expanded(
              //   child: _selectedIndex == 0 ? _buildJunkTab() : _buildSkipTab(),
              // ),
              Expanded(child: _buildJunkTab()),
              // Save Button
            ],
          ),
        ),
        Obx(() => _controller.isLoading.value
            ? Container(
                width: AppSizer.width,
                height: AppSizer.height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainColor,
                    // strokeWidth: width * 0.0025,
                  ),
                ),
              )
            : const SizedBox()),
      ],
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
                return Obx(() => ServiceCard(
                      title: service['title']!,
                      iconPath: service['icon']!,
                      isSelected: _controller.selectedJunkServices
                          .contains(service['title']!),
                      onTap: () =>
                          _controller.toggleJunkService(service['title']!),
                      // isProfile: true,
                    ));
              },
            ),
          ),
          const SizedBox(height: 16),
          // Obx(() {
          //   return
          AuthButton(
            text: 'Add Services',
            onPressed: () async {
              await _controller.saveSelectedServices();
            },
            // onPressed: _controller.isButtonEnabled.value
            //     ? () {
            //         _controller.saveSelectedServices();
            //       }
            //     : null,
            // buttonColor: _controller.isButtonEnabled.value
            //     ? AppColor.mainColor
            //     : AppColor.greyColor,
            // );
            // }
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
  //                     title: skip['title']!,
  //                     iconPath: skip['icon']!,
  //                     isSelected: _controller.selectedSkipHireServices
  //                         .contains(skip['title']!),
  //                     onTap: () =>
  //                         _controller.toggleSkipService(skip['title']!),
  //                   ));
  //             },
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //         SizedBox(
  //           width: double.infinity,
  //           child: ElevatedButton(
  //             onPressed: _controller.isLoading.value
  //                 ? null
  //                 : _controller.saveSelectedServices,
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
  //                     text: 'Add Services',
  //                     color: Colors.white,
  //                     fontSize: 16,
  //                     fontWeight: FontWeight.bold,
  //                   ),
  //           ),
  //         ),
  //         const SizedBox(height: 16),
  //       ],
  //     ),
  //   );
  // }
}

//() async => await _controller.saveSelectedServices(),
