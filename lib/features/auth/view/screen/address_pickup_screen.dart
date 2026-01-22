// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
// import 'package:junk_removal_provider/utils/components/text/my_text.dart';
// import '../../../../utils/constants/app_colors.dart';
// import '../../../../utils/constants/app_sizes.dart';
// import '../../../../utils/constants/app_text_field.dart';
// import '../../controller/address_pickup_controller.dart';
// import '../widgets/address_card.dart';

// class AddressPickupScreen extends StatefulWidget {
//   final VoidCallback onTap;
//   final String? selectedAddress;
//   const AddressPickupScreen({
//     super.key,
//     required this.onTap,
//     this.selectedAddress,
//   });

//   @override
//   State<AddressPickupScreen> createState() => _AddressPickupScreenState();
// }

// class _AddressPickupScreenState extends State<AddressPickupScreen> {
//   late AddressPickupController controller;
//   final FocusNode _focusNode = FocusNode();
//   @override
//   void initState() {
//     controller = Get.put(AddressPickupController());
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (widget.selectedAddress != null && widget.selectedAddress != "") {
//         controller.setSelectedAdress(context, widget.selectedAddress!);
//       }
//       _focusNode.requestFocus();
//     });

//     super.initState();
//   }

//   @override
//   void dispose() {
//     _focusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;

//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(AppSizer.appBarHeight),
//         child: const CustomAppBar(title: "Pick Address"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.045,
//           vertical: height * 0.02,
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Brife Heading of for user to pick the pickup location
//               // Container(
//               //   width: width,
//               //   padding: EdgeInsets.symmetric(
//               //     horizontal: width * 0.04,
//               //     vertical: height * 0.01,
//               //   ),
//               //   decoration: BoxDecoration(
//               //     color: AppColor.lightBlue,
//               //     borderRadius: BorderRadius.circular(10),
//               //   ),
//               //   child: AppTextPoppins(
//               //     text:
//               //         "Choose your pickup point by entering the address below, So that riders can select the nearest point to them.",
//               //     fontSize: AppSizer.fontSize11,
//               //     fontWeight: FontWeight.w500,
//               //     color: AppColor.black.withOpacity(0.8),
//               //     maxLines: 10,
//               //   ),
//               // ),
//               // SizedBox(height: height * 0.014),
//               Obx(() {
//                 final xz = controller.addressList.isNotEmpty;
//                 final isAddressEmpty =
//                     controller.addressController.text.isNotEmpty;
//                 return AppTextField(
//                   controller: controller.addressController,
//                   hintText: "Search for company's location",
//                   isBorder: true,
//                   borderColor: const Color.fromARGB(255, 228, 227, 227),
//                   fillColor: const Color(0xFFFCFCFC),
//                   focusNode: _focusNode,
//                   suffixIcon: Visibility(
//                     visible: isAddressEmpty,
//                     child: InkWell(
//                       onTap: () => controller.addressController.clear(),
//                       child: Icon(
//                         Icons.clear,
//                         color: AppColor.black,
//                         size: width * 0.05,
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//               SizedBox(height: height * 0.02),
//               Obx(
//                     () => Visibility(
//                   visible: controller.addressList.isNotEmpty,
//                   child: SizedBox(height: height * 0.02),
//                 ),
//               ),
//               Obx(
//                     () => Visibility(
//                   visible: controller.addressList.isNotEmpty &&
//                       controller.addressController.text.isNotEmpty,
//                   child: MyTextPoppins(
//                     text: "  Suggested Address",
//                     fontSize: width * 0.03,
//                     fontWeight: FontWeight.w500,
//                     color: AppColor.black.withOpacity(0.4),
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.01),
//               Obx(
//                     () => Visibility(
//                   visible: controller.addressList.isNotEmpty &&
//                       controller.addressController.text.isNotEmpty,
//                   child: ListView.builder(
//                     padding: EdgeInsets.zero,
//                     shrinkWrap: true,
//                     itemCount: controller.addressList.length,
//                     itemBuilder: (context, index) {
//                       final address =
//                       controller.addressList[index]['description'];
//                       return AddressCard(
//                         address: address,
//                         onTap: () {
//                           controller.setSelectedAdress(context, address);
//                           widget.onTap();
//                           Get.back();
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ),
//               SizedBox(height: height * 0.02),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
