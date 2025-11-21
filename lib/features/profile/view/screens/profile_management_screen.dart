 import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart'; 
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/constants/app_utils.dart';
import '../../../../utils/routing/router.dart'; 
import '../../../chat_module/helper/chat_cache_image.dart';
import '../../widgets/profile_tabs.dart'; 

class ProfileManagementScreen extends StatefulWidget {
  const ProfileManagementScreen({super.key});

  @override
  State<ProfileManagementScreen> createState() =>
      _ProfileManagementScreenState();
}

class _ProfileManagementScreenState extends State<ProfileManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  Worker? _providerWorker;

  final List<Map<String, String>> junkServices = [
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
  final CurrentUserController curUserController = Get.find();
  int _getTabLength(String? serviceType) => serviceType == "Both" ? 4 : 3;

  @override
  void initState() {
    super.initState();
    print(
        "Provider Model: ${curUserController.providerModel.value?.serviceType }");
    final initialLength =
        _getTabLength(curUserController.providerModel.value?.serviceType);
    _tabController = TabController(length: initialLength, vsync: this);

    _providerWorker = ever(curUserController.providerModel, (provider) {
      final newLength = _getTabLength(provider?.serviceType);
      if (newLength != _tabController.length) {
        final currentIndex = _tabController.index;
        final maxIndex = newLength - 1;
        final initialIndex = currentIndex > maxIndex ? maxIndex : currentIndex;
        _tabController.dispose();
        _tabController = TabController(
          length: newLength,
          vsync: this,
          initialIndex: initialIndex,
        );
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _providerWorker?.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Obx(() {
      var data = curUserController.providerModel.value;

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          // leading: null,
          centerTitle: true,
          title: Text(
            "Profile",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Get.toNamed(AppRouter.settings);
              },
              icon: SvgPicture.asset('assets/icons/settings_icon.svg'),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Provider Info
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: ChatCacheImage(
                      image: data?.businessInfo?.companyLogo ?? '',
                      width: width * 0.25,
                      height: width * 0.25,
                      isNetworkImage: false,
                      emptyWidget: ChatCacheImage(
                        image: data?.businessInfo?.companyLogo ?? '',
                        width: width * 0.14,
                        height: width * 0.14,
                        isNetworkImage: true,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Container(
                  //   width: 100,
                  //   height: 100,
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     image: DecorationImage(
                  //       image: NetworkImage(
                  //         data?.businessInfo?.companyLogo ?? '',
                  //       ),
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),

                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data?.businessInfo?.companyName?.capitalize ??
                              "SkipRight Hire",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 16, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(
                              AppUtils.calculateAverageRating(data?.reviews ?? [])
                                  .toStringAsFixed(1),
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '( ${AppUtils.getStarRatings(data?.reviews ?? [])[6] ?? 0.0} review)',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data?.businessInfo?.companyAddress?.capitalize ??
                              "Unit 5, Industrial Park, Greenwood Business Estate,\nDublin 12, D12 K8X4, Ireland.",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // TextButton.icon(
                  //   onPressed: () {
                  //     Get.toNamed(AppRouter.businessDetails);
                  //   },
                  //   icon: Icon(Icons.edit, color: AppColor.mainColor, size: 16),
                  //   label: Text(
                  //     "Edit",
                  //     style: GoogleFonts.poppins(color: AppColor.mainColor),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(height: 16),

              // Tabs Section
              data?.serviceType == "Both"
                  ? TabBar(
                      controller: _tabController,
                      labelColor: AppColor.mainColor,
                      unselectedLabelColor: Colors.grey,
                      indicatorColor: AppColor.mainColor,
                      dividerColor: Colors.transparent,
                      tabs: [
                        const Tab(text: "Junk"),
                        const Tab(text: "Skip Hire"),
                        const Tab(text: "About"),
                        const Tab(text: "Reviews"),
                      ],
                    )
                  : data?.serviceType == "Junk Removal"
                      ? TabBar(
                          controller: _tabController,
                          labelColor: AppColor.mainColor,
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: AppColor.mainColor,
                          dividerColor: Colors.transparent,
                          tabs: [
                            const Tab(text: "Junk"),
                            const Tab(text: "About"),
                            const Tab(text: "Reviews"),
                          ],
                        )
                      : TabBar(
                          controller: _tabController,
                          labelColor: AppColor.mainColor,
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: AppColor.mainColor,
                          dividerColor: Colors.transparent,
                          tabs: [
                            const Tab(text: "Skip Hire"),
                            const Tab(text: "About"),
                            const Tab(text: "Reviews"),
                          ],
                        ),

              SizedBox(
                height: AppSizer.height * 0.58,
                child: data?.serviceType == "Both"
                    ? TabBarView(
                        controller: _tabController,
                        children: [
                          //junk
                          buildGridContent(
                              junkServices, data?.services?.junkService ?? []),
                          // skip
                          buildSkipHireTab(),
                          // About Tab
                          buildAboutTab(
                              data?.businessInfo?.companyDescription ?? '',
                              data?.businessInfo?.businessEmail ?? '',
                              data?.businessInfo?.companyAddress ?? '',
                              data?.businessInfo?.phoneNumber ?? ''),
                          // Reviews Tab
                          buildReviewsTab(data?.reviews ?? []),
                        ],
                      )
                    : data?.serviceType == "Junk Removal"
                        ? TabBarView(
                            controller: _tabController,
                            children: [
                              //junk
                              buildGridContent(junkServices,
                                  data?.services?.junkService ?? []),
                              // About Tab
                              buildAboutTab(
                                  data?.businessInfo?.companyDescription ?? '',
                                  data?.businessInfo?.businessEmail ?? '',
                                  data?.businessInfo?.companyAddress ?? '',
                                  data?.businessInfo?.phoneNumber ?? ''),
                              // Reviews Tab
                              buildReviewsTab(data?.reviews ?? []),
                            ],
                          )
                        : TabBarView(
                            controller: _tabController,
                            children: [
                              // skip
                              buildSkipHireTab(),
                              // About Tab
                              buildAboutTab(
                                  data?.businessInfo?.companyDescription ?? '',
                                  data?.businessInfo?.businessEmail ?? '',
                                  data?.businessInfo?.companyAddress ?? '',
                                  data?.businessInfo?.phoneNumber ?? ''),
                              // Reviews Tab
                              buildReviewsTab(data?.reviews ?? []),
                            ],
                          ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
