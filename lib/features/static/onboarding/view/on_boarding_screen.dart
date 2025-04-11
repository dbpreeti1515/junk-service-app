import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/constants/app_images.dart';
import 'package:junk_removal_provider/utils/constants/app_text.dart';
import 'package:junk_removal_provider/utils/routing/router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../data/datasources/local/user_prefrence.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Get.offNamed(AppRouter.signUp);
      UserPreferenceStorage.saveIsFirstTime(true);
      print(
          'Is first time: ${UserPreferenceStorage.getIsFirstTime().toString()}');
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            children: [
              // 1st Page
              OnboardingPage(
                image: AppImages.onboarding1,
                title: AppText.onboardingTitle1,
                subtitle: AppText.onboardingSubtitle1,
                backgroundImage: AppImages.one,
                height: height,
                width: width,
              ),
              // 2nd Page with custom curve height
              OnboardingPageSecond(
                image: AppImages.skipMain,
                title: AppText.onboardingTitle2,
                subtitle: AppText.onboardingSubtitle2,
                backgroundImage: AppImages.two,
                height: height,
                width: width,
              ),
              // 3rd Page
              OnboardingPage(
                image: AppImages.onboarding3,
                title: AppText.onboardingTitle3,
                subtitle: AppText.onboardingSubtitle3,
                backgroundImage: AppImages.three,
                height: height,
                width: width,
              ),
            ],
          ),
          Positioned(
            bottom: height * 0.08,
            left: 20,
            right: 0,
            child: SmoothPageIndicator(
              controller: _pageController,
              count: 3,
              effect: ExpandingDotsEffect(
                dotHeight: 10,
                dotWidth: 12,
                spacing: 8,
                dotColor: Colors.white.withOpacity(0.5),
                activeDotColor: Colors.white,
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.06,
            right: width * 0.05,
            width: width * 0.18,
            height: height * 0.06,
            child: FloatingActionButton(
              onPressed: _nextPage,
              backgroundColor: Colors.white,
              child: SvgPicture.asset(AppImages.arrowIcon),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget for the 1st & 3rd screen with unique curve height

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String backgroundImage;
  final double height;
  final double width;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.backgroundImage,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: width,
          height: height * 0.38,
          child: Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Center(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                height: height * 0.30,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 15,
        ),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(
                  backgroundImage,
                  // fit: BoxFit.cover,
                  fit: BoxFit.fill,
                  width: width,
                ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          title,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Text(
                        subtitle,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Widget for the 2nd screen with unique curve height
class OnboardingPageSecond extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String backgroundImage;
  final double height;
  final double width;

  const OnboardingPageSecond({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.backgroundImage,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: width,
          height: height * 0.50, // Adjust the height as per Figma
          child: Center(
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              height: height * 0.35, // Adjust for the second screen image
            ),
          ),
        ),
        SizedBox(
          height: 35,
        ),
        Expanded(
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SvgPicture.asset(
                  backgroundImage,
                  fit: BoxFit.fill,
                  height: height * 0.5, // Custom height for the curve
                ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      Text(
                        subtitle,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          height: 1.6,
                        ),
                      ),
                      SizedBox(height: height * 0.05),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
