import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:device_preview/device_preview.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'utils/constants/app_colors.dart';
import 'utils/constants/app_sizes.dart';
import 'utils/routing/router.dart'; // Import 2Device Preview

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(
    DevicePreview(
      enabled: false,
      // enabled: true,
      // enabled: !kReleaseMode,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    return GlobalLoaderOverlay(
      duration: Durations.medium4,
      reverseDuration: Durations.medium4,
      overlayColor: Colors.grey.withOpacity(0.6),
      overlayWidgetBuilder: (_) {
        //ignored progress for the moment
        return const Center(
          child: CircularProgressIndicator(color: AppColor.mainColor),
        );
      },
      child: GetMaterialApp(
        useInheritedMediaQuery: true, // Important for Device Preview
        title: 'Junk Removal',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.white,
          colorScheme: ColorScheme.light(
            primary: AppColor.mainColor,
            onPrimary: AppColor.white,
          ),
        ),
        initialRoute: AppRouter.splash,
        getPages: AppRouter.routes,
        locale: DevicePreview.locale(context), // Add locale support
        builder: DevicePreview.appBuilder, // Add Device Preview builder
      ),
    );
  }
}
