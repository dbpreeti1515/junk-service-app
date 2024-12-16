import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'utils/constants/app_colors.dart';
import 'utils/constants/app_sizes.dart';
import 'utils/routing/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    AppRes.init(context);

    return GetMaterialApp(
      title: 'Junk Removal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.white,
      ),
      initialRoute: AppRouter.splash,
      getPages: AppRouter.routes,
    );
  }
}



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