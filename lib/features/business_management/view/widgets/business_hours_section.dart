import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../settings/controller/update_business_details_controller.dart';
import '../../contoller/business_details_controller.dart';

class BusinessHoursSection extends StatelessWidget {
  BusinessHoursSection({super.key});

  final BusinessDetailsController _controller =
      Get.find<BusinessDetailsController>();

  @override
  Widget build(BuildContext context) {
    final List<String> daysOfWeek = [
      'sunday',
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Business Hours:',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Obx(() => Column(
              children: List.generate(7, (index) {
                String day = daysOfWeek[index];
                var dayData = _controller.businessHours[day]!;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      // Day label
                      Expanded(
                        child: Text(
                          day.capitalizeFirst ?? '',
                          style: GoogleFonts.poppins(fontSize: 14),
                        ),
                      ),

                      // Open/Closed Switch
                      Switch(
                        value: dayData['open'],
                        activeColor: AppColor.mainColor,
                        onChanged: (value) {
                          _controller.toggleBusinessDay(day, value);

                          // Restore default timings when opened again
                          if (value) {
                            // _controller.businessHours[day]!['openingTime'] =
                            //     '9:00 AM';
                            // _controller.businessHours[day]!['closingTime'] =
                            //     '5:00 PM';
                            _controller.businessHours.refresh();
                          }
                        },
                      ),
                      const SizedBox(width: 2),

                      // Open/Closed Label
                      Text(
                        dayData['open'] ? 'Open' : 'Closed',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: dayData['open'] ? Colors.teal : Colors.red,
                        ),
                      ),

                      // Timings Section
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            InkWell(
                              onTap: dayData['open']
                                  ? () => _controller.pickTime(
                                      context, day, 'openingTime')
                                  : null, // Disable if closed
                              child: Text(
                                dayData['openingTime'] ?? '9:00 AM',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: dayData['open']
                                      ? Colors.black
                                      : Colors.grey,
                                ),
                              ),
                            ),
                            const Text(' - ',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                            InkWell(
                              onTap: dayData['open']
                                  ? () => _controller.pickTime(
                                      context, day, 'closingTime')
                                  : null, // Disable if closed
                              child: Text(
                                dayData['closingTime'] ?? '5:00 PM',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: dayData['open']
                                      ? Colors.black
                                      : Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            )),
      ],
    );
  }
}

class UpdateBusinessHoursSection extends StatelessWidget {
  UpdateBusinessHoursSection({super.key});

  final UpdateBusinessDetailsController _controller =
  Get.find<UpdateBusinessDetailsController>();

  @override
  Widget build(BuildContext context) {
    final List<String> daysOfWeek = [
      'sunday',
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday'
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Business Hours:',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Obx(() => Column(
          children: List.generate(7, (index) {
            String day = daysOfWeek[index];
            var dayData = _controller.businessHours[day]!;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  // Day label
                  Expanded(
                    child: Text(
                      day.capitalizeFirst ?? '',
                      style: GoogleFonts.poppins(fontSize: 14),
                    ),
                  ),

                  // Open/Closed Switch
                  Switch(
                    value: dayData['open'],
                    activeColor: AppColor.mainColor,
                    onChanged: (value) {
                      _controller.toggleBusinessDay(day, value);

                      // Restore default timings when opened again
                      if (value) {
                        // _controller.businessHours[day]!['openingTime'] =
                        // '9:00 AM';
                        // _controller.businessHours[day]!['closingTime'] =
                        // '5:00 PM';
                        // _controller.businessHours.refresh();
                        print("----------------${_controller.businessHours[day]!['openingTime']}");
                      }
                    },
                  ),
                  const SizedBox(width: 2),

                  // Open/Closed Label
                  Text(
                    dayData['open'] ? 'Open' : 'Closed',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: dayData['open'] ? Colors.teal : Colors.red,
                    ),
                  ),

                  // Timings Section
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: dayData['open']
                              ? () => _controller.pickTime(
                              context, day, 'openingTime')
                              : null, // Disable if closed
                          child: Text(
                            dayData['openingTime'] ?? '9:00 AM',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: dayData['open']
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                        const Text(' - ',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey)),
                        InkWell(
                          onTap: dayData['open']
                              ? () => _controller.pickTime(
                              context, day, 'closingTime')
                              : null, // Disable if closed
                          child: Text(
                            dayData['closingTime'] ?? '5:00 PM',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: dayData['open']
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        )),
      ],
    );
  }
}
