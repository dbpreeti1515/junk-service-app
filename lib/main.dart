import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:device_preview/device_preview.dart';
import 'utils/constants/app_colors.dart';
import 'utils/constants/app_sizes.dart';
import 'utils/routing/router.dart'; // Import Device Preview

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

    return GetMaterialApp(
      useInheritedMediaQuery: true, // Important for Device Preview
      title: 'Junk Removal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.white,
      ),
      initialRoute: AppRouter.splash,
      getPages: AppRouter.routes,
      locale: DevicePreview.locale(context), // Add locale support
      builder: DevicePreview.appBuilder, // Add Device Preview builder
    );
  }
}

// comment

// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'utils/constants/app_colors.dart';
// import 'utils/constants/app_sizes.dart';
// import 'utils/routing/router.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp();

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     AppRes.init(context);

//     return GetMaterialApp(
//       title: 'Junk Removal',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         scaffoldBackgroundColor: AppColor.white,
//       ),
//       initialRoute: AppRouter.splash,
//       getPages: AppRouter.routes,
//     );
//   }
// }

//BELOW WIDGET CONTEXT
// -- Set the status bar color and system navigation bar color
// SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//   statusBarColor: Colors.black,
//   systemNavigationBarColor: Colors.black,
//   statusBarIconBrightness: Brightness.light,
//   systemNavigationBarIconBrightness: Brightness.light,
// ));

// BELOW SCAFFOLD LINE
// textSelectionTheme: TextSelectionThemeData(
//   cursorColor: AppColor.red,
//   selectionColor: AppColor.red.withOpacity(0.2),
//   selectionHandleColor: AppColor.red,
// ),

// routeInformationProvider: AppGoRouter.router.routeInformationProvider,
// routeInformationParser: AppGoRouter.router.routeInformationParser,
// routerDelegate: AppGoRouter.router.routerDelegate,
