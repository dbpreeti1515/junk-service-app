import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../utils/constants/app_colors.dart';
import '../../../utils/constants/app_images.dart';
import '../../../utils/constants/app_list.dart';
import '../controller/navigation_controller.dart';

class NavigationMenu extends StatelessWidget {
  static const String routeName = '/bottomBar';
  final int? selectedIndex;
  const NavigationMenu({
    super.key,
    this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    // final width = MediaQuery.sizeOf(context).width;
    // final height = MediaQuery.sizeOf(context).height;
    final controller =
        Get.put(NavigationMenuController(preferredIndex: selectedIndex));

    return PopScope(
      canPop: true,
      child: SafeArea(
        top: false,
        child: Scaffold(
          // backgroundColor: AppColor.background,
          body: PageView(
            physics: const NeverScrollableScrollPhysics(),
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            children: controller.pages,
          ),
          bottomNavigationBar: Obx(
            () => Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children:
                        List.generate(AppList.bottomBarItems.length, (index) {
                      final isSelected =
                          controller.selectedIndex.value == index;
                      return Expanded(
                        child: InkWell(
                          onTap: () => controller.onItemTapped(index),
                          child: Column(
                            children: [
                              SvgPicture.asset(
                                controller.selectedIndex.value == index
                                    ? AppList.bottomBarItems[index].selectedIcon
                                    : AppList
                                        .bottomBarItems[index].unselectedIcon,
                                width: 24,
                              ),
                              SizedBox(height: 6),
                              Text(
                                AppList.bottomBarItems[index].label,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? AppColor.mainColor
                                      : Colors.grey,
                                ),
                              ),
                              Visibility(
                                visible:
                                    controller.selectedIndex.value == index,
                                child:
                                    SvgPicture.asset(AppImages.indicatorIcon),
                              )
                            ],
                          ),
                        ),
                      );
                    }),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
