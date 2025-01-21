import "package:flutter/material.dart";
import "package:get/get.dart";
import "package:junk_removal_provider/utils/routing/router.dart";
import "../../../../utils/constants/app_images.dart";

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize the animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Define a Tween animation that scales from 0.5 (small) to 1.0 (normal size)
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    // Start the animation
    _controller.forward();

    // Navigate to the next screen after a delay
    Future.delayed(const Duration(seconds: 3), () {
     Get.offAllNamed(AppRouter.onBoarding);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Image.asset(AppImages.splashPng, height: 220),
        ),
      ),
    );
  }
}


// import "package:flutter/material.dart";
// import "package:get/get.dart"; 
// import "package:junk_removal_provider/utils/constants/app_images.dart";

// import "../controller/splash_screen_controller";

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final SplashController splashController = Get.put(SplashController());

//     return Scaffold(
//       body: Center(
//         child: Obx(
//           () => ScaleTransition(
//             scale: splashController.scaleAnimation,
//             child: Image.asset(AppImages.splashPng, height: 220),
//           ),
//         ),
//       ),
//     );
//   }
// }





 
