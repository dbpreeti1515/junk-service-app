// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:junk_removal_user/features/chat_module/models/chat_room_model.dart';
// import 'package:junk_removal_user/utils/components/texts/my_texts.dart';
// import 'package:junk_removal_user/utils/constants/app_sizes.dart';

// class RecivedMessage extends StatelessWidget {
//   final MessageModel message;
//   const RecivedMessage({
//     super.key,
//     required this.message,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final time =
//         DateFormat('hh:mm a').format(DateTime.parse(message.createdAt));
//     final width = MediaQuery.sizeOf(context).width;
//     final height = MediaQuery.sizeOf(context).height;

//     return Container(
//       margin: EdgeInsets.only(right: width * 0.2),
//       padding: EdgeInsets.symmetric(
//         horizontal: width * 0.04,
//         vertical: height * 0.012,
//       ),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF7F9FC),
//         borderRadius: BorderRadius.only(
//           topLeft: const Radius.circular(12),
//           topRight: const Radius.circular(12),
//           bottomLeft: Radius.circular(0),
//           bottomRight: Radius.circular(12),
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(
//             width: width * 0.5,
//             child: MyTextPoppins(
//               text: message.message,
//               fontSize: AppSizer.fontSize12,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//               maxLines: 100,
//             ),
//           ),
//           const SizedBox(width: 4),
//           MyTextPoppins(
//             text: time,
//             fontSize: AppSizer.fontSize10,
//             fontWeight: FontWeight.w600,
//             color: Colors.grey,
//           ),
//         ],
//       ),
//     );
//   }
// }
