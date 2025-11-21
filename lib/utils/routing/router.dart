import 'package:get/get.dart';
import 'package:junk_removal_provider/features/auth/view/screen/address_pickup_screen.dart';
import 'package:junk_removal_provider/features/auth/view/screen/email_otp_screen.dart';
import 'package:junk_removal_provider/features/auth/view/screen/email_verification_screen.dart';
import 'package:junk_removal_provider/features/bids/model/skip_model_class.dart';
import 'package:junk_removal_provider/features/bids/view/skip_flow/placed_skip_bid.dart';
import 'package:junk_removal_provider/features/business_management/view/screens/business_details_screen.dart';
import 'package:junk_removal_provider/features/auth/view/screen/sign_in_screen.dart';
import 'package:junk_removal_provider/features/auth/view/screen/sign_up_screen.dart';
import 'package:junk_removal_provider/features/bids/view/screen/bids_screen.dart';
import 'package:junk_removal_provider/features/bids/view/screen/place_bid_screen.dart';
import 'package:junk_removal_provider/features/bids/view/widgets/bid_place_bottom_sheet.dart';
import 'package:junk_removal_provider/features/chat_module/view/screens/chat_screen.dart';
import 'package:junk_removal_provider/features/dashboard/view/screens/dashboard_screen.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/edit_bid_price_screen.dart';
import 'package:junk_removal_provider/features/jobs/view/screens/jobs_screen.dart';
import 'package:junk_removal_provider/features/notification/view/notification_screen.dart';
import 'package:junk_removal_provider/features/profile/view/screens/personal_information.dart';
import 'package:junk_removal_provider/features/profile/view/screens/profile_management_screen.dart';
import 'package:junk_removal_provider/features/profile/view/screens/settings_screen.dart';
import 'package:junk_removal_provider/features/service_details/view/service_detail_screen.dart';
import 'package:junk_removal_provider/features/services/view/screens/my_services_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/account_settings_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/bank_details.dart';
import 'package:junk_removal_provider/features/settings/view/screens/contact_us_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/feedback_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/notification_management.dart';
import 'package:junk_removal_provider/features/settings/view/screens/rating_review_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/transaction_history_screen.dart';
import 'package:junk_removal_provider/features/settings/view/screens/update_business_details.dart';
import 'package:junk_removal_provider/features/settings/view/screens/update_services_screen.dart';
import 'package:junk_removal_provider/features/static/splash/view/splash_screen.dart';
import '../../data/models/pick_address_argumanent_model.dart';
import '../../features/auth/model/provider_model.dart';
import '../../features/business_management/view/screens/document_upload_screen.dart';
 
import '../../features/navigation/view/navigation_menu.dart';
import '../../features/profile/view/screens/faq_screen.dart';
import '../../features/profile/view/screens/privacy_policy.dart';
import '../../features/profile/view/screens/terms_conditions_screen.dart';
import '../../features/settings/view/screens/my_completed_jobs.dart';
import '../../features/settings/view/screens/update_service_details.dart';
import '../../features/static/onboarding/view/on_boarding_screen.dart';
import '../../figma_design.dart';

abstract class AppRouter {
  AppRouter._();
  static const splash = '/';
  static const home = '/home';
  static const onBoarding = '/on-boarding';
  static const signUp = '/signup';
  static const signIn = '/signin';
  static const emailOtp = '/email-otp';
  static const verifyOtp = '/verify-otp';
  static const emailVerification = '/email-verification';
  static const resetPassword = '/reset-password';
  static const navigation = '/nav-menu';
  static const businessDetails = '/business-details';
  static const docUpload = '/doc-upload';
  static const notification = '/notification';
  static const myServices = '/myServices';
  static const serviceDetails = '/serviceDetails';
  static const bids = '/bids';
  static const myJobs = '/my-jobs';
  static const update_services_screen = '/update_services_screen';
  static const update_services_area = '/update_services_area';
  static const update_business_details = '/update_business_details';
  static const profile = '/profile';
  static const message = '/messages';
  static const placeBid = '/place-bid';
  static const placedSkipBid = '/place-skip-bid';
  static const editBid = '/edit-bid';
  static const settings = '/settings';
  static const bidsheet = '/bidsheet';
  static const privacyPolicy = '/privacy-policy';
  static const termsConditions = '/terms-conditions';
  static const aboutUs = '/about-us';
  static const contactUs = '/contact-us';
  static const faq = '/faq';
  static const navMenu = "/nav-menu";
  static const personalInfo = "/personal-info";
  static const bankDetails = "/bank-details";
  static const notifyManagement = "/notify-management";
  static const transactionhistory = "/transaction-history";
  static const chatScreen = "/chat-screen";
  static const rating = "/rating-review";
  static const myCompletedJobs = "/my-Completed-Jobs";
  static const feedback = "/feedback";
  static const addressPickUp = "/address-pickup";
  static const accountSettings = "/account-settings";
  static const calculatorDesign = "/calculator-design";

// GetX Route Configuration
  static final List<GetPage> routes = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: onBoarding, page: () => const OnboardingScreen()),
    GetPage(name: signUp, page: () => SignUpScreen()),
    GetPage(name: signIn, page: () => SignInScreen()),
    GetPage(
      name: AppRouter.emailVerification,
      page: () => EmailVerificationScreen(),
    ),
    GetPage(name: businessDetails, page: () => BusinessDetailsScreen()),
    GetPage(name: myServices, page: () => const MyServicesScreen()),
    GetPage(name: serviceDetails, page: () => const ServiceDetailScreen()),
    GetPage(name: docUpload, page: () => const DocumentUploadScreen()),
    GetPage(name: emailOtp, page: () => EmailOtpScreen()),
    GetPage(
      name: navigation,
      page: () => NavigationMenu(),
      // binding: NavigationBinding(),
    ),
    GetPage(name: home, page: () => const DashboardScreen()),
    GetPage(name: notification, page: () => NotificationScreen()),
    GetPage(
      name: bids,
      page: () {
        final args = Get.arguments;
        String? origin;
        if (args is Map) {
          final map = args.cast<dynamic, dynamic>();
          origin = map['origin'] as String?;
        } else if (args is String) {
          origin = args;
        }
        return BidsScreen(origin: origin);
      },
    ),
    GetPage(
      name: myJobs,
      page: () {
        final args = Get.arguments;
        String? origin;
        if (args is Map) {
          final map = args.cast<dynamic, dynamic>();
          origin = map['origin'] as String?;
        } else if (args is String) {
          origin = args;
        }
        return JobsScreen(origin: origin);
      },
    ),
    GetPage(
        name: update_services_screen, page: () => const UpdateServicesScreen()),
    GetPage(name: update_services_area, page: () => UpdateServiceDetails()),
    GetPage(
        name: update_business_details,
        page: () => const UpdateBusinessDetails()),
    GetPage(name: message, page: () => const ChatScreen()),
    GetPage(name: profile, page: () => const ProfileManagementScreen()),
    GetPage(
      name: placeBid,
      page: () => PlaceBidScreen(
        bid: Get.arguments['bid'] as BidModelClass,
        // addedNotes: Get.arguments['addedNotes'] as String?,
        bidedAmount: Get.arguments['bidedAmount'] as String?,
        origin: Get.arguments['origin'] as String,
      ),
    ),
    GetPage(
      name: placedSkipBid,
      page: () => PlacedSkipBid(
        skip: Get.arguments['skip'] as SkipModelClass,
        // addedNotes: Get.arguments['addedNotes'] as String?,
        bidedAmount: Get.arguments['bidedAmount'] as String?,
        origin: Get.arguments['origin'] as String,
      ),
    ),
    GetPage(
      name: editBid,
      page: () => EditBidPriceScreen(
        jobs: Get.arguments['jobs'] as MyJobsModel,
        bidedAmount: Get.arguments['bidedAmount'] as String?,
      ),
    ),
    GetPage(name: settings, page: () => const SettingsScreen()),
    GetPage(name: bidsheet, page: () => const BidPlacedBottomSheet()),
    GetPage(name: personalInfo, page: () => const PersonalDetailsScreen()),
    GetPage(name: bankDetails, page: () => const BankDetailsScreen()),
    GetPage(name: notifyManagement, page: () => const NotificationManagement()),
    GetPage(name: chatScreen, page: () => const ChatScreen()),
    GetPage(name: transactionhistory, page: () => TransactionHistoryScreen()),
    GetPage(name: rating, page: () => const RatingReviewScreen()),
    GetPage(name: myCompletedJobs, page: () => MyCompletedJobs()),
    GetPage(name: contactUs, page: () => const ContactUsScreen()),
    GetPage(name: feedback, page: () => FeedbackScreen()),
    GetPage(name: AppRouter.privacyPolicy, page: () => PrivacyPolicy()),
    GetPage(name: AppRouter.termsConditions, page: () => TermsAndConditions()),
    GetPage(name: AppRouter.faq, page: () => FaqScreen()),
    GetPage(
        name: AppRouter.accountSettings,
        page: () => const AccountSettingsScreen()),
    GetPage(
        name: AppRouter.calculatorDesign,
        page: () => const CoffeeDetailScreen()),
    GetPage(
      name: AppRouter.addressPickUp,
      page: () {
        final args = Get.arguments as PickAddressArgumentModel;
        return AddressPickupScreen(
          onTap: args.onTap,
          selectedAddress: args.selectedAddress,
        );
      },
    ),
  ];
}

//
// GoRoute(
// path: AppRouter.privacyPolicy,
// builder: (context, state) {
// // Retrieve the title and file path from extra
// final title = state.extra is Map ? (state.extra as Map)['title'] : '';
// final filePath =
// state.extra is Map ? (state.extra as Map)['filePath'] : '';
//
// return PrivacyPolicy(
// title: title ?? 'Details',
// filePath: filePath ?? '',
// );
// },
// ),

// GoRoute(
//   name: "navMenu",
//   path: "/nav-menu",
//   pageBuilder: (context, state) {
//     // Dynamically pass the selected tab index
//        final index = int.tryParse(state.uri.queryParameters['index'] ?? "0") ?? 0;
//     return MaterialPage(
//       child: NavigationMenu(selectedIndex: index), // NavMenu with index
//     );
//   },
// ),
