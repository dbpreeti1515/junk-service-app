import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/features/bids/view/screen/bids_screen.dart';
import 'package:junk_removal_provider/features/chat_module/view/screens/messages_screen.dart';
import 'package:junk_removal_provider/features/dashboard/view/screens/dashboard_screen.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/jobs_screen.dart';
import 'package:junk_removal_provider/features/profile/view/screens/profile_management_screen.dart';

class NavigationMenuController extends GetxController {
  final int? preferredIndex;
  NavigationMenuController({this.preferredIndex});
  static NavigationMenuController get instance => Get.find();

  @override
  void onInit() {
    selectedIndex.value = preferredIndex ?? 0;
    pageController = PageController(initialPage: selectedIndex.value);
    // Ensure the PageController is on the correct page
    Future.microtask(() {
      pageController.jumpToPage(selectedIndex.value);
    });
    super.onInit();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // Variables
  Rx<int> selectedIndex = 0.obs;
  late PageController pageController;

  // Screens
  List<Widget> pages = [
    const DashboardScreen(),
    const BidsScreen(),
    const JobsScreen(),
    const MessagesScreen(),
    const ProfileManagementScreen(),
  ];

  // Update the current page when Tapped
  void onItemTapped(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  // On Page Changed
  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}











// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../../../features/bids/view/screen/bids_screen.dart';
// import '../../../../../features/jobs/view/screens/jobs_screen.dart';
// import '../../../../../features/profile/view/screens/profile_management_screen.dart';
// import '../../chat_module/view/screens/messages_screen.dart';
// import '../../dashboard/view/screens/dashboard_screen.dart';
// import '../model/navigation_model.dart';
//
// class NavigationMenuController extends GetxController {
//   final int? preferredIndex;
//   NavigationMenuController({this.preferredIndex});
//
//   static NavigationMenuController get instance => Get.find();
//
//   @override
//   void onInit() {
//     selectedIndex.value = preferredIndex ?? 0;
//     pageController = PageController(initialPage: selectedIndex.value);
//     super.onInit();
//   }
//
//   @override
//   void onClose() {
//     pageController.dispose();
//     super.onClose();
//   }
//
//   Rx<int> selectedIndex = 0.obs;
//   late PageController pageController;
//
//   final List<Widget> pages = [
//     const DashboardScreen(),
//     const BidsScreen(),
//     const JobsScreen(),
//     const MessagesScreen(),
//     const ProfileManagementScreen(),
//   ];
//
//   // final List<BottomBarItemModel> bottomBarItems = [
//   //   BottomBarItemModel(
//   //     label: 'Home',
//   //     selectedIcon: "assets/icons/home_selected.svg",
//   //     unselectedIcon: "assets/icons/home_icon.svg",
//   //   ),
//   //   BottomBarItemModel(
//   //     label: 'Bids',
//   //     selectedIcon: "assets/icons/bids_selected.svg",
//   //     unselectedIcon: "assets/icons/bids_icon.svg",
//   //   ),
//   //   BottomBarItemModel(
//   //     label: 'My Jobs',
//   //     selectedIcon: "assets/icons/jobs_selected.svg",
//   //     unselectedIcon: "assets/icons/jobs_icon.svg",
//   //   ),
//   //   BottomBarItemModel(
//   //     label: 'Messages',
//   //     selectedIcon: "assets/icons/messages_selected.svg",
//   //     unselectedIcon: "assets/icons/message_icon.svg",
//   //   ),
//   //   BottomBarItemModel(
//   //     label: 'Profile',
//   //     selectedIcon: "assets/icons/profile_selected.svg",
//   //     unselectedIcon: "assets/icons/profile_icon.svg",
//   //   ),
//   // ];
//
//   void onItemTapped(int index) {
//     selectedIndex.value = index;
//     pageController.jumpToPage(index);
//   }
//
//   void onPageChanged(int index) {
//     selectedIndex.value = index;
//   }
// }
