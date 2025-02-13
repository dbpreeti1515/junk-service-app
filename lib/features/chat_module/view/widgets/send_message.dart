// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:junk_removal_user/features/chat_module/controllers/chat_image_controller.dart';
// import 'package:junk_removal_user/features/chat_module/models/chat_room_model.dart';
// import 'package:junk_removal_user/features/chat_module/view/widgets/chat_helper.dart';
// import 'package:junk_removal_user/utils/components/texts/my_texts.dart';
// import 'package:junk_removal_user/utils/constants/app_sizes.dart';

// class SentMessage extends StatelessWidget {
//   final MessageModel message;
//   const SentMessage({
//     super.key,
//     required this.message,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;

//     final time = DateFormat('hh:mm a').format(
//       DateTime.parse(message.createdAt),
//     );
//     final userId = FirebaseAuth.instance.currentUser?.uid;

//     IconData statusIcon = ChatHelper.getStatusIcon(userId!, message)['icon'];
//     Color iconColor = ChatHelper.getStatusIcon(userId, message)['color'];

//     if (message.messageType == MessageType.image) {
//       return buildImage(context, message);
//     }
//     return Container(
//       margin: EdgeInsets.only(left: width * 0.2),
//       padding: EdgeInsets.symmetric(
//         horizontal: width * 0.04,
//         vertical: height * 0.012,
//       ),
//       decoration: BoxDecoration(
//         color: const Color(0xFFD1F5F6),
//         borderRadius: BorderRadius.only(
//           topLeft: const Radius.circular(12),
//           topRight: const Radius.circular(12),
//           bottomLeft: Radius.circular(12),
//           bottomRight: Radius.circular(0),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(
//             width: width * 0.45,
//             child: MyTextPoppins(
//               text: message.message,
//               fontSize: AppSizer.fontSize12,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//               maxLines: 100,
//             ),
//           ),
//           Row(
//             children: [
//               MyTextPoppins(
//                 text: time,
//                 fontSize: AppSizer.fontSize10,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey,
//               ),
//               SizedBox(width: width * 0.012),
//               Icon(
//                 statusIcon,
//                 color: iconColor,
//                 size: width * 0.04,
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }

//   Widget buildImage(BuildContext context, MessageModel message) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     final time = DateFormat('hh:mm a').format(
//       DateTime.parse(message.createdAt),
//     );
//     final controller = Get.put(ChatImageController());

//     final userId = FirebaseAuth.instance.currentUser?.uid;

//     IconData statusIcon = ChatHelper.getStatusIcon(userId!, message)['icon'];
//     Color iconColor = ChatHelper.getStatusIcon(userId, message)['color'];

//     return Container(
//       margin: EdgeInsets.only(left: width * 0.2),
//       padding: EdgeInsets.all(width * 0.012),
//       decoration: BoxDecoration(
//         color: const Color(0xFFD1F5F6),
//         borderRadius: BorderRadius.only(
//           topLeft: const Radius.circular(12),
//           topRight: const Radius.circular(12),
//           bottomLeft: Radius.circular(12),
//           bottomRight: Radius.circular(0),
//         ),
//       ),
//       child: Stack(
//         // mainAxisSize: MainAxisSize.min,
//         // crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           ChatHelper.showMessage(context: context, message: message),
//           Positioned(
//             bottom: height * 0.006,
//             right: width * 0.04,
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 MyTextPoppins(
//                   text: time,
//                   fontSize: AppSizer.fontSize10,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey,
//                 ),
//                 SizedBox(width: width * 0.012),
//                 Icon(
//                   statusIcon,
//                   color: iconColor,
//                   size: width * 0.04,
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
