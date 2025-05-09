import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/controllers/current_user_controller.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_list.dart';
import 'package:junk_removal_provider/utils/constants/app_sizes.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/routing/router.dart';
import '../../../auth/model/provider_model.dart';
import '../../../chat_module/helper/chat_cache_image.dart';
import '../../../services/view/widgets/service_cards.dart';
import '../../widgets/skip_hire_card.dart';

class ProfileManagementScreen extends StatefulWidget {
  const ProfileManagementScreen({super.key});

  @override
  State<ProfileManagementScreen> createState() =>
      _ProfileManagementScreenState();
}

class _ProfileManagementScreenState extends State<ProfileManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> junkServices = [
    {'title': 'Junk Removal', 'icon': 'assets/icons/vehicle.svg'},
    {'title': 'Commercial Junk', 'icon': 'assets/icons/commercial.svg'},
    {'title': 'House Clearance', 'icon': 'assets/icons/house.svg'},
    {'title': 'Shed Removal', 'icon': 'assets/icons/shed.svg'},
    {'title': 'Single Item', 'icon': 'assets/icons/item.svg'},
    {'title': 'Kitchen Removal', 'icon': 'assets/icons/kitchen.svg'},
    {'title': 'Garden Waste', 'icon': 'assets/icons/garden.svg'},
    {'title': 'Attic Clearance', 'icon': 'assets/icons/attic.svg'},
    {'title': 'Shed Clearout', 'icon': 'assets/icons/shed.svg'},
  ];
  late CurrentUserController curUserController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    curUserController = Get.find();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Obx(() {
      var data = curUserController.providerModel.value;

      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          // leading: null,
          centerTitle: true,
          title: Text(
            "Profile",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          actions: [
            IconButton(
              onPressed: () {
                Get.toNamed(AppRouter.settings);
              },
              icon: SvgPicture.asset('assets/icons/settings_icon.svg'),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Provider Info
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: ChatCacheImage(
                      image: data?.businessInfo?.companyLogo ?? '',
                      width: width * 0.25,
                      height: width * 0.25,
                      isNetworkImage: false,
                      emptyWidget: ChatCacheImage(
                        image: data?.businessInfo?.companyLogo ?? '',
                        width: width * 0.14,
                        height: width * 0.14,
                        isNetworkImage: true,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Container(
                  //   width: 100,
                  //   height: 100,
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     image: DecorationImage(
                  //       image: NetworkImage(
                  //         data?.businessInfo?.companyLogo ?? '',
                  //       ),
                  //       fit: BoxFit.cover,
                  //     ),
                  //   ),
                  // ),

                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data?.businessInfo?.companyName?.capitalize ??
                              "SkipRight Hire",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 16, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(
                              '${_calculateAverageRating(data?.reviews ?? []) ?? 0.0}',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '( ${_getStarRatings(data?.reviews ?? [])[6] ?? 0.0} review)',
                              style: GoogleFonts.poppins(
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          data?.businessInfo?.companyAddress?.capitalize ??
                              "Unit 5, Industrial Park, Greenwood Business Estate,\nDublin 12, D12 K8X4, Ireland.",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // TextButton.icon(
                  //   onPressed: () {
                  //     Get.toNamed(AppRouter.businessDetails);
                  //   },
                  //   icon: Icon(Icons.edit, color: AppColor.mainColor, size: 16),
                  //   label: Text(
                  //     "Edit",
                  //     style: GoogleFonts.poppins(color: AppColor.mainColor),
                  //   ),
                  // ),
                ],
              ),
              const SizedBox(height: 16),

              // Tabs Section
              TabBar(
                controller: _tabController,
                labelColor: AppColor.mainColor,
                unselectedLabelColor: Colors.grey,
                indicatorColor: AppColor.mainColor,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: "Junk"),
                  Tab(text: "Skip Hire"),
                  Tab(text: "About"),
                  Tab(text: "Reviews"),
                ],
              ),

              SizedBox(
                height: AppSizer.height * 0.58,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Junk Tab
                    _buildGridContent(
                        junkServices, data?.services?.junkService ?? []),
                    // Skip Hire Tab
                    _buildSkipHireTab(data?.services?.skipServices ?? []),
                    // About Tab
                    _buildAboutTab(
                        data?.businessInfo?.companyDescription ?? '',
                        data?.businessInfo?.businessEmail ?? '',
                        data?.businessInfo?.companyAddress ?? '',
                        data?.businessInfo?.phoneNumber ?? ''),
                    // Reviews Tab
                    _buildReviewsTab(data?.reviews ?? []),
                  ],
                ),
              ),
            ],
          ),
        ),
        // bottomNavigationBar: CustomBottomNavBar(),
      );
    });
  }

  Widget _buildGridContent(
      List<Map<String, String>> services, List<String> junkServices) {
    // Filter the services that exist in junkServices
    final filteredServices = services
        .where((service) => junkServices.contains(service['title']))
        .toList();

    return filteredServices.isEmpty
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.info_circle_fill,
                size: 24,
                color: Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                'No Junk Removal Services',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          )
        : Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GridView.builder(
              itemCount: filteredServices.length, // Use filtered list
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 4,
                childAspectRatio: 3 / 3,
              ),
              itemBuilder: (context, index) {
                final service =
                    filteredServices[index]; // Get from filtered list
                return ServiceCard(
                  title: service['title']!,
                  iconPath: service['icon']!,
                  isSelected: true,
                  isProfile: false,
                  onTap: () {},
                );
              },
            ),
          );
  }

  Widget _buildSkipHireTab(List<String> skipServices) {
    final skipHireData = [
      {
        'title': '2- Cubic Yard Skip',
        'price': '€80',
        'icon': 'assets/icons/skip_hire.png'
      },
      {
        'title': '4- Cubic Yard Skip',
        'price': '€100',
        'icon': 'assets/icons/skip_hire.png'
      },
      {
        'title': '6- Cubic Yard Skip',
        'price': '€120',
        'icon': 'assets/icons/skip_hire.png'
      },
      {
        'title': '8- Cubic Yard Skip',
        'price': '€140',
        'icon': 'assets/icons/skip_hire.png'
      },
    ];

    return skipServices.isEmpty
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: AppSizer.height * 0.1),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    CupertinoIcons.info_circle_fill,
                    size: 24,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'No Skip Hire Services',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              )
            ],
          )
        : ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: skipServices.length,
            itemBuilder: (context, index) {
              final skip = skipServices[index];
              final price = 80 * ((index + 1) * 2);
              return SkipHireCard(
                title: skipServices[index]!,
                price: "\$ ${price}",
                imagePath: "assets/icons/skip_hire.png",
              );
            },
          );
  }

  Widget _buildAboutTab(
      String detail, String email, String location, String contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // About the Company Section
          Text(
            "About the Company",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            detail.isNotEmpty ? detail : 'Unavailable',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),

          // Contact Details Section
          Text(
            "Contact Details :",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Email Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/email_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  email.isNotEmpty ? email : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Address Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/location_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  location.isNotEmpty ? location : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Phone Contact
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/contact_icon.svg',
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  contact.isNotEmpty ? contact : 'Unavailable',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

// Widget _buildReviewsTab(List<Reviews> reviewsList) {
//   return SingleChildScrollView(
//     padding: const EdgeInsets.symmetric(horizontal: 16),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 16),
//
//         // Client Ratings & Reviews Title
//         Text(
//           "Client Ratings & Reviews",
//           style: GoogleFonts.poppins(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 8),
//
//         // Ratings Section
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Average Rating
//             Column(
//               children: [
//                 Text(
//                   "4.8",
//                   style: GoogleFonts.poppins(
//                     fontSize: 36,
//                     fontWeight: FontWeight.bold,
//                     color: AppColor.mainColor,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   "154 reviews",
//                   style: GoogleFonts.poppins(
//                     fontSize: 14,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(width: 16),
//
//             // Rating Bars
//             Expanded(
//               child: Column(
//                 children: List.generate(5, (index) {
//                   final star = 5 - index;
//                   final count = [163, 39, 3, 0, 0][index];
//                   final percentage = (count / 163).clamp(0.0, 1.0);
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 2.0),
//                     child: Row(
//                       children: [
//                         Text(
//                           "$star",
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             color: Colors.grey[700],
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: LinearProgressIndicator(
//                             value: percentage,
//                             backgroundColor: Colors.grey[300],
//                             valueColor:
//                                 AlwaysStoppedAnimation(AppColor.mainColor),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Text(
//                           "$count",
//                           style: GoogleFonts.poppins(
//                             fontSize: 14,
//                             color: Colors.grey[700],
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//               ),
//             ),
//           ],
//         ),
//
//         const SizedBox(height: 16),
//         const Divider(),
//         const SizedBox(height: 8),
//
//         // All Reviews Title
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               "All Reviews",
//               style: GoogleFonts.poppins(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             // Dropdown Menu
//             DropdownButton<String>(
//               value: "Recent Reviews",
//               items: const [
//                 DropdownMenuItem(
//                   value: "Recent Reviews",
//                   child: Text("Recent Reviews"),
//                 ),
//                 DropdownMenuItem(
//                   value: "Old Reviews",
//                   child: Text("Recent Reviews"),
//                 ),
//                 DropdownMenuItem(
//                   value: "Highest Rated",
//                   child: Text("Highest Rated"),
//                 ),
//                 DropdownMenuItem(
//                   value: "Lowest Rated",
//                   child: Text("Lowest Rated"),
//                 ),
//               ],
//               onChanged: (value) {},
//               style: GoogleFonts.poppins(
//                 fontSize: 14,
//                 color: Colors.black,
//               ),
//               underline: const SizedBox(), // Remove the underline
//               icon: const Icon(Icons.keyboard_arrow_down),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//
//         // Review List
//         ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: 2,
//           itemBuilder: (context, index) {
//             return _buildReviewCard();
//           },
//         ),
//       ],
//     ),
//   );
// }

  Widget _buildReviewsTab(List<Reviews> reviewsList) {
    // Calculate the average rating
    double averageRating = _calculateAverageRating(reviewsList);

    // Get star distribution (1 to 5 star ratings count)
    Map<int, int> starRatings = _getStarRatings(reviewsList);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // Client Ratings & Reviews Title
          Text(
            "Client Ratings & Reviews",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),

          // Ratings Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Average Rating
              Column(
                children: [
                  Text(
                    averageRating.toStringAsFixed(1),
                    style: GoogleFonts.poppins(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColor.mainColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${reviewsList.length} reviews",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),

              // Rating Bars
              Expanded(
                child: Column(
                  children: List.generate(5, (index) {
                    final star = 5 - index;
                    final count = starRatings[star] ?? 0;
                    final percentage =
                        (count / reviewsList.length).clamp(0.0, 1.0);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0),
                      child: Row(
                        children: [
                          Text(
                            "$star",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: LinearProgressIndicator(
                              value: percentage,
                              backgroundColor: Colors.grey[300],
                              valueColor:
                                  AlwaysStoppedAnimation(AppColor.mainColor),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "$count",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),

          // All Reviews Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "All Reviews",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Dropdown Menu
              DropdownButton<String>(
                value: "Recent Reviews",
                items: const [
                  DropdownMenuItem(
                    value: "Recent Reviews",
                    child: Text("Recent Reviews"),
                  ),
                  DropdownMenuItem(
                    value: "Old Reviews",
                    child: Text("Recent Reviews"),
                  ),
                  DropdownMenuItem(
                    value: "Highest Rated",
                    child: Text("Highest Rated"),
                  ),
                  DropdownMenuItem(
                    value: "Lowest Rated",
                    child: Text("Lowest Rated"),
                  ),
                ],
                onChanged: (value) {},
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                ),
                underline: const SizedBox(), // Remove the underline
                icon: const Icon(Icons.keyboard_arrow_down),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Review List
          reviewsList.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: AppSizer.height * 0.1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          CupertinoIcons.star,
                          size: 24,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'No ratings available',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    )
                  ],
                )
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviewsList.length,
                  itemBuilder: (context, index) {
                    return _buildReviewCard(reviewsList[index]);
                  },
                ),
        ],
      ),
    );
  }

// Function to calculate the average rating
  double _calculateAverageRating(List<Reviews> reviewsList) {
    if (reviewsList.isEmpty) return 0.0;
    double totalRating = 0;
    for (var review in reviewsList) {
      totalRating += review.rating ?? 0;
    }
    return totalRating / reviewsList.length;
  }

// Function to calculate the star rating distribution (1 to 5 stars)
  Map<int, int> _getStarRatings(List<Reviews> reviewsList) {
    Map<int, int> starRatings = {
      1: 0,
      2: 0,
      3: 0,
      4: 0,
      5: 0,
      6: 0
    }; // 6 represents total reviews count

    int totalReviews =
        0; // To count all reviews, including those with no rating

    for (var review in reviewsList) {
      final rating = review.rating?.toInt();

      // Increment total reviews count
      totalReviews++;

      if (rating != null && starRatings.containsKey(rating)) {
        starRatings[rating] = (starRatings[rating] ?? 0) + 1;
      }
    }

    // Set the total reviews count in the map (6 represents total reviews)
    starRatings[6] = totalReviews;

    return starRatings;
  }

// Widget _buildReviewCard() {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8.0),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               radius: 20,
//               backgroundImage: AssetImage("assets/images/chat_profile.png"),
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Aditi N.",
//                     style: GoogleFonts.poppins(
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Text(
//                     "Jul 21, 2024 • 11:59 am • Household Junk Removal",
//                     style: GoogleFonts.poppins(
//                       fontSize: 12,
//                       color: Colors.grey[700],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               decoration: BoxDecoration(
//                 color: AppColor.mainColor,
//                 borderRadius: BorderRadius.circular(4),
//               ),
//               child: Text(
//                 "4.5",
//                 style: GoogleFonts.poppins(
//                   fontSize: 12,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 8),
//         Text(
//           "Hired a medium-sized skip for a home renovation project. The skip was delivered promptly, and the staff were very helpful in explaining how long I could keep it. The only issue was that the collection was delayed by a day, but overall a great experience. Will use SkipRight Hires again!",
//           style: GoogleFonts.poppins(
//             fontSize: 14,
//             color: Colors.grey[700],
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           "view more",
//           style: GoogleFonts.poppins(
//             fontSize: 14,
//             color: AppColor.mainColor,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     ),
//   );
// }

  Widget _buildReviewCard(Reviews review) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: ChatCacheImage(
                  image: review.profilePic ?? '',
                  width: AppSizer.width * 0.1,
                  height: AppSizer.width * 0.1,
                  isNetworkImage: false,
                  emptyWidget: ChatCacheImage(
                    image: AppList.dummyProfile,
                    width: AppSizer.width * 0.1,
                    height: AppSizer.width * 0.1,
                    isNetworkImage: true,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name ?? "Anonymous",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      review.createdAt ?? "Unknown Date",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.mainColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  review.rating?.toStringAsFixed(1) ?? "0.0",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            review.review ?? "No Review Provided",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "view more",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColor.mainColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
