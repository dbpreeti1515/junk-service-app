import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../utils/components/app_bar/custom_app_bar.dart';
import '../../../../utils/constants/app_colors.dart';
import '../widgets/bid_place_bottom_sheet.dart';

class PlaceBidScreen extends StatefulWidget {
  const PlaceBidScreen({super.key});

  @override
  State<PlaceBidScreen> createState() => _PlaceBidScreenState();
}

class _PlaceBidScreenState extends State<PlaceBidScreen> {
  void showBidPlacedBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BidPlacedBottomSheet(),
    );


    Future.delayed(const Duration(seconds: 3), () {
      if (Get.isBottomSheetOpen ?? false) {
        Get.back(); // Close the bottom sheet
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Place Your Bid',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.02),

            // Image Slider
            Container(
              height: height * 0.25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[300],
              ),
              child: PageView(
                children: List.generate(3, (index) {
                  // Replace with your images list
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/featured_job.png',
                      fit: BoxFit.cover,
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: height * 0.015),

            // Information Section
            _buildInfoText(
                "Kind of Junk", "Junk Removal, Garden Waste, House Clearance"),
            _buildInfoText("Type", "Furniture, Green Waste"),
            _buildInfoText("Expected amount of junk to be disposed",
                "Volume: 8 cubic yards, Is Equivalent to: 16 wheelie bins"),

            // Description
            _buildInfoSection("Description",
                "A residential property in the heart of Dublin requires the removal of accumulated household junk, including old furniture, appliances, and miscellaneous debris."),

            // Special Instructions
            _buildInfoSection(
                "Special Instructions",
                "Please ensure all items are carefully handled to avoid damage to the property.\n"
                    "Items should be disposed of in an environmentally friendly manner, with recyclable materials sorted and processed accordingly.\n"
                    "The service provider must bring their equipment and transportation vehicle for the removal."),

            // Service Date Picker
            DateTimePicker(
              title: "Service Date",
              icon: Icons.calendar_today,
              initialDate: DateTime.now(),
            ),

            // Service Time Picker
            _buildServiceTimePicker(),

            // Location
            _buildInfoText("Location", "45 Abbey Street, Dublin 1, Ireland"),

            // Notes
            _buildInputField("Add Notes", "Add notes here..."),

            SizedBox(height: height * 0.015),

            // Bid Amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildText("Your share :", "€96.65"),
                    _buildText("D-Clutter share :", "€25.57"),
                    _buildText("Credit card fees :", "€2.78"),
                  ],
                ),
                SizedBox(
                  width: width * 0.4,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter your Bid",
                      prefixText: "€ ",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.03),
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: SvgPicture.asset('assets/icons/cancle_icon.svg'),
                  label: Text(
                    'Cancel',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.mainColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
                OutlinedButton.icon(
                  onPressed: () {
                    showBidPlacedBottomSheet(context); // Trigger bottom sheet
                  },
                  icon: SvgPicture.asset('assets/icons/place_bid.svg'),
                  label: Text(
                    'Place Bid',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColor.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColor.mainColor,
                    side: BorderSide(color: AppColor.mainColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: height * 0.03),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoText(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 5),
          Text(
            content,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              content,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceTimePicker() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Service Time :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              _buildTimeField("01 : 00 PM"),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text("To", style: GoogleFonts.poppins(fontSize: 14)),
              ),
              _buildTimeField("04 : 00 PM"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeField(String time) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          time,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, String hintText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: hintText,
              filled: true,
              fillColor: Colors.grey[200],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildText(String label, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(label,
              style:
                  GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
          SizedBox(width: 8),
          Text(amount,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class DateTimePicker extends StatefulWidget {
  final String title;
  final IconData icon;
  final DateTime initialDate;

  const DateTimePicker({
    super.key,
    required this.title,
    required this.icon,
    required this.initialDate,
  });

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate;
  }

  Future<void> _pickDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "${widget.title} :",
            style:
                GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _pickDate(context),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${selectedDate.day} / ${selectedDate.month} / ${selectedDate.year}",
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.grey[600]),
                  ),
                  Icon(widget.icon, color: Colors.grey[600]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
