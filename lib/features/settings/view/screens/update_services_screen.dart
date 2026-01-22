import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../auth/view/widgets/auth_button.dart';
import '../../../bids/view/widgets/toggle_widget.dart';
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
    });
  }

  @override
  Widget build(BuildContext context) {
    var serviceType =
        curUserController.providerModel.value?.serviceType ?? "Junk Removal";
    return SafeArea(
      top: false,
      child: Scaffold(
          appBar: CustomAppBar(
            title: 'My Services',
            showBackButton: true,
          ),
          body: serviceType == "Both"
              ? Column(
                  children: [
                    // Tab Bar
                    Container(
                      margin: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Obx(() {
                            return ToggleWidget(
                              isFirstOptionSelected:
                                  _controller.showSkipDetails.value,
                              onToggle: (value) =>
                                  _controller.showSkipDetails.value = value,
                              firstOptionText: 'Junk Removal',
                              secondOptionText: 'Skip Hire',
                            );
                          }),
                        ],
                      ),
                    ),
                    Obx(() {
                      return Expanded(
                          child: _controller.showSkipDetails.value
                              ? _buildJunkTab()
                              : _buildSkipTab());
                    })
                  ],
                )
              : Column(
                  children: [
                    MyTextPoppins(
                        text: serviceType == "Junk Removal"
                            ? 'Junk Removal'
                            : "Skip Hire",
                        color: AppColor.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                    Expanded(
                        child: serviceType == "Junk Removal"
                            ? _buildJunkTab()
                            : _buildSkipTab()),
                  ],
                )),
    );
  }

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
          AuthButton(
            text: 'Update Services',
            onPressed: () async {
              await _controller.saveSelectedServicesUpdate(context);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSkipTab() {
    return Obx(() {
      var skipData = _controller.skipSizes;
      return _controller.isSkipLoading.value
          ? GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 4 / 5,
              ),
              itemCount: skipData.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomShimmer(
                  height: AppSizer.height * 0.275,
                  width: AppSizer.width * 0.95,
                  borderRadius: 12,
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 4 / 5,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: skipData.length,
                      itemBuilder: (context, index) {
                        final skip = skipData[index];
                        return Obx(() {
                          return SkipServiceCard(
                            name: skip.name ?? '',
                            image: skip.image ?? '',
                            dimension: skip.dimensions ?? '',
                            capacity: skip.dimensions ?? '',
                            isSelected: _controller.selectedSkipHireServices
                                .contains(skip.skipId),
                            onTap: () =>
                                _controller.toggleSkipService(skip.skipId!),
                          );
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(() {
                    return AuthButton(
                      text: 'Update Services',
                      onPressed: _controller.isSkipButtonEnabled.value
                          ? () async => await _controller
                              .saveSelectedServicesUpdate(context)
                          : null,
                      buttonColor: _controller.isSkipButtonEnabled.value
                          ? AppColor.mainColor
                          : AppColor.greyColor,
                    );
                  }),
                  const SizedBox(height: 16),
                ],
              ),
            );
    });
  }
}
