import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/data/notification/controller/notification_controller.dart';
import 'package:junk_removal_provider/features/dashboard/controller/dashboard_controller.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import '../../../../controllers/current_user_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../bids/controller/bid_screen_controller.dart';
import '../../../bids/view/screen/applybids.dart';
import '../../../navigation/controller/navigation_controller.dart';
import '../../../navigation/view/navigation_menu.dart';
import '../widgets/bids_section.dart';
import '../widgets/featured_job_card.dart';
import '../widgets/info_cards.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardController dashboardController =
      Get.put(DashboardController());
  final CurrentUserController currentUserController =
      Get.put(CurrentUserController());
  final NotificationController notificationController =
      Get.put(NotificationController());
  final BidScreenController bidScreenController =
      Get.put(BidScreenController());

  @override
  void initState() {
    super.initState();
    // Defer fetch until after the first build completes to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final providerId = FirebaseAuth.instance.currentUser?.uid ?? '';
      dashboardController.fetchProvider(providerId).then((_) {
        // Fetch bids after provider is loaded
        _fetchBids(providerId);
      });
    });
  }

  void _fetchBids(String providerId) {
    if (providerId.isEmpty) return;

    final provider = currentUserController.providerModel.value;
    if (provider?.serviceType == "Both") {
      bidScreenController.fetchAllBids(providerId);
    } else if (provider?.serviceType == "Junk Removal") {
      bidScreenController.fetchJunkRemovalBids(providerId);
    } else if (provider?.serviceType == "Skip Hire") {
      bidScreenController.fetchSkipRequests(providerId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Obx(() {
      var notificationCount = notificationController.notifications.length;
      var provider = dashboardController.providerModel.value;
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          elevation: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextPoppins(
                text: "${provider?.businessInfo?.companyName?.capitalize}",
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              Row(
                children: [
                  Text(
                    provider?.businessInfo?.companyAddress?.capitalize ??
                        '123 Main Street',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  // Icon(Icons.arrow_drop_down, color: Colors.grey),
                ],
              ),
            ],
          ),
          actions: [
            Stack(
              children: [
                IconButton(
                  icon: SvgPicture.asset(AppImages.bellIcon),
                  onPressed: () {
                    Get.toNamed(AppRouter.notification);
                  },
                ),
                Positioned(
                  right: 10,
                  top: 12,
                  child: CircleAvatar(
                    radius: 6,
                    backgroundColor: Colors.red,
                    child: Text(notificationCount.toString(),
                        style:
                            const TextStyle(fontSize: 8, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
        body: RefreshIndicator(
          color: AppColor.mainColor,
          backgroundColor: Colors.white,
          onRefresh: () async {
            dashboardController.pendingBidsCount();
            dashboardController.jobsInProgressCount();
            await bidScreenController
                .fetchAllBids(provider?.authInfo?.userId ?? '');
            await bidScreenController
                .fetchJunkRemovalBids(provider?.authInfo?.userId ?? '');
            await bidScreenController
                .fetchSkipRequests(provider?.authInfo?.userId ?? '');
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info Cards Layout
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.to(ApplyBids());
                        },
                        child: InfoCards(
                          title: 'Pending\nQuotes',
                          count:
                              dashboardController.pendingBidsCount.toString(),
                          color: Colors.orange.shade50,
                          height: 120,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Get.toNamed(AppRouter.myJobs,
                              arguments: {'origin': 'jobInProgress'});
                        },
                        child: InfoCards(
                          title: 'Jobs in\nProgress',
                          count: dashboardController.jobsInProgressCount
                              .toString(),
                          color: Colors.purple.shade50,
                          height: 120,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRouter.transactionhistory);
                  },
                  child: InfoCards(
                    title: 'Total Earnings',
                    count: '€ ${provider?.totalEarn}',
                    color: Colors.lightBlue.shade50,
                    width: width,
                  ),
                ),

                // Featured Job Card
                const SizedBox(height: 20),

                FeaturedJobCard(),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Quotes',
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    TextButton(
                      onPressed: () {
                        Get.delete<NavigationMenuController>();
                        Get.to(() => NavigationMenu(selectedIndex: 1));
                      },
                      child: Text("View All",
                          style: TextStyle(
                            color: AppColor.black,
                            decoration: TextDecoration.underline,
                          )),
                    ),
                  ],
                ),
                BidsSection(),
              ],
            ),
          ),
        ),
      );
    });
  }
}
