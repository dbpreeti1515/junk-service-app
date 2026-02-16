import 'package:flutter/material.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:lottie/lottie.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Lottie Animation
                SizedBox(
                  height: 200,
                  width: 200,
                  child: Lottie.asset(
                    'assets/lottie/no_internet_animation.json',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 24),

                // Title
                MyTextPoppins(
                  text: "No Internet Connection",
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                // Subtitle
                MyTextPoppins(
                  text: "Please check your internet settings and try again.",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
