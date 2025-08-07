import '../../features/navigation/model/navigation_model.dart';
import 'app_images.dart';

class AppList {
  static List<BottomBarItemModel> bottomBarItems = [
    BottomBarItemModel(
      selectedIcon: AppImages.homeSelectedIcon,
      unselectedIcon: AppImages.homeIcon, label: 'Home',
      // label: 'Home',
    ),
    BottomBarItemModel(
      selectedIcon: AppImages.bidsSelectedIcon,
      unselectedIcon: AppImages.bidsIcon, label: 'Quotes',
      // label: 'Bids',
    ),
    BottomBarItemModel(
      selectedIcon: AppImages.jobsSelectedIcon,
      unselectedIcon: AppImages.jobsIcon, label: 'My Jobs',
      // label: 'My Jobs',
    ),
    BottomBarItemModel(
      selectedIcon: AppImages.messageSelectedIcon,
      unselectedIcon: AppImages.messageIcon, label: 'Messages',
      // label: 'Messages',
    ),
    BottomBarItemModel(
      selectedIcon: AppImages.profileSelectedIcon,
      unselectedIcon: AppImages.profileIcon, label: 'Profile',
      // label: 'Profile',
    ),
  ];

  static String dummyProfile = 'https://w7.pngwing.com/pngs/722/101/png-transparent-computer-icons-user-profile-circle-abstract-miscellaneous-rim-account.png';
}
