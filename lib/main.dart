import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'data/notification/services/notification_services.dart';
import 'utils/constants/app_colors.dart';
import 'utils/constants/app_sizes.dart';
import 'utils/routing/router.dart';
// import 'package:device_preview/device_preview.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  final notificationService = NotificationService();
  // notificationService.initialize();
  notificationService.showNotification(message.data);
  print("Background Message: ${message.data}");
  final context = navigatorKey.currentContext;
  if (context != null) {
    // context.pushNamed(AppRoute.notification.name);
    //context.push(AppRoutes.NOTIFICATION_SCREEN);
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // final notificationService = NotificationService();
  // notificationService.initialize();
  // notificationService.getToken();

  runApp(const MyApp());
  // runApp(
  //   DevicePreview(
  //     enabled: true,
  //     // enabled: !kReleaseMode,
  //     builder: (context) => const MyApp(),
  //   ),
  // );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    await _notificationService.initialize();
    await _notificationService.getToken();
  }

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
        useInheritedMediaQuery: true,
        title: 'Junk Removal',
        debugShowCheckedModeBanner: false,
        navigatorKey: navigatorKey,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.white,
          colorScheme: ColorScheme.light(
            primary: AppColor.mainColor,
            onPrimary: AppColor.white,
          ),
        ),
        initialRoute: AppRouter.splash,
        getPages: AppRouter.routes,
        // locale: DevicePreview.locale(context), // Add locale support
        // builder: DevicePreview.appBuilder,
      ),
    );
  }
}
