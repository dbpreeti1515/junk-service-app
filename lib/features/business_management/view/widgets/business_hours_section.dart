import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

class BusinessHoursSection extends StatefulWidget {
  const BusinessHoursSection({super.key});

  @override
  State<BusinessHoursSection> createState() => _BusinessHoursSectionState();
}

class _BusinessHoursSectionState extends State<BusinessHoursSection> {
  final List<String> _daysOfWeek = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday'
  ];

  final List<bool> _daysOpenStatus =
      List.generate(7, (index) => true); // Default to open
  final List<TimeOfDay> _openingTimes =
      List.generate(7, (index) => const TimeOfDay(hour: 9, minute: 0));
  final List<TimeOfDay> _closingTimes =
      List.generate(7, (index) => const TimeOfDay(hour: 17, minute: 0));

  Future<void> _selectTime(
      BuildContext context, int index, bool isOpeningTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isOpeningTime ? _openingTimes[index] : _closingTimes[index],
    );
    if (picked != null) {
      setState(() {
        if (isOpeningTime) {
          _openingTimes[index] = picked;
        } else {
          _closingTimes[index] = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Business Hours:',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        ...List.generate(7, (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _daysOfWeek[index],
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                ),
                Switch(
                  value: _daysOpenStatus[index],
                  activeColor:
                      AppColor.mainColor, // Adjust to match your theme color
                  onChanged: (value) {
                    setState(() {
                      _daysOpenStatus[index] = value;
                    });
                  },
                ),
                SizedBox(width: 2),
                Text(
                  _daysOpenStatus[index] ? 'Open' : 'Closed',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: _daysOpenStatus[index] ? Colors.teal : Colors.red,
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: _daysOpenStatus[index]
                            ? () => _selectTime(context, index, true)
                            : null, // Disable time selection if closed
                        child: Text(
                          _openingTimes[index].format(context),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: _daysOpenStatus[index]
                                ? Colors.black
                                : Colors.grey,
                          ),
                        ),
                      ),
                      const Text(' - ', style: TextStyle(fontSize: 12)),
                      InkWell(
                        onTap: _daysOpenStatus[index]
                            ? () => _selectTime(context, index, false)
                            : null, // Disable time selection if closed
                        child: Text(
                          _closingTimes[index].format(context),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: _daysOpenStatus[index]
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
      ],
    );
  }
}
