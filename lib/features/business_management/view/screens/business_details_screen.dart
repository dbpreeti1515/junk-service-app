import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/auth/view/widgets/auth_button.dart';
import 'package:junk_removal_provider/features/business_management/contoller/business_details_controller.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';
import '../../../../utils/components/text/my_text.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/file_picker/file_picker_controller.dart';
import '../widgets/business_hours_section.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final BusinessDetailsController _controller =
      Get.put(BusinessDetailsController());

  final FilePickerController filePickerController =
      Get.put(FilePickerController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            top: false,
            child: Scaffold(
              appBar: CustomAppBar(
                title: 'Business Details',
                showBackButton: true,
              ),
              body: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: _controller.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      _buildTextField(
                        'Company Name :',
                        _controller.companyNameError,
                        _controller.companyNameController,
                        'Company Name',
                        false,
                        (value) {
                          // Validate full name field
                          if (_controller.companyNameController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Name is required';
                          } else if (_controller
                                  .companyNameController.value.text
                                  .trim()
                                  .length <
                              3) {
                            return 'Name must be at least 3 characters long';
                          }
                          return null;
                        },
                        "Enter Valid Name",
                        _controller.updateFullName,
                      ),
                      _buildUploadLogoSection(),
                      _buildTextField(
                        'About the company :',
                        _controller.companyAboutError,
                        _controller.descriptionController,
                        'Description',
                        false,
                        (value) {
                          // Validate full name field
                          if (_controller.descriptionController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Data is required';
                          } else if (_controller
                                  .descriptionController.value.text
                                  .trim()
                                  .length <
                              10) {
                            return 'Data must be at least 10 characters long';
                          }
                          return null;
                        },
                        "Enter Valid Data",
                        _controller.updateAbout,
                        maxLines: 3,
                      ),
                      // MyTextPoppins(
                      //   text: 'Company Address:',
                      //   fontSize: 14,
                      // ),
                      /// Commenting because not needing
                      // SizedBox(height: height * 0.002),
                      // Obx(
                      //   () => InkWell(
                      //     onTap: () {
                      //       Get.toNamed(
                      //         AppRouter.addressPickUp,
                      //         arguments: PickAddressArgumentModel(
                      //           onTap: () => _controller.setAddress(context),
                      //           selectedAddress: _controller.address.value == ""
                      //               ? null
                      //               : _controller.address.value,
                      //         ),
                      //       );
                      //     },
                      //     child: Container(
                      //       padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                      //       height: height * 0.06,
                      //       decoration: BoxDecoration(
                      //         border: Border.all(
                      //           color: AppColor.containerGreyBorder,
                      //           width: width * 0.002,
                      //         ),
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //       child: Row(
                      //         children: [
                      //           SvgPicture.asset(
                      //             AppImages.locationIcon,
                      //           ),
                      //           SizedBox(width: width * 0.02),
                      //           _controller.address.value == ""
                      //               ? MyTextPoppins(
                      //                   text: "Address",
                      //                   fontSize: AppSizer.fontSize18,
                      //                   color: AppColor.grey,
                      //                 )
                      //               : SizedBox(
                      //                   width: width * 0.6,
                      //                   child: MyTextPoppins(
                      //                     text: _controller.address.value,
                      //                     fontSize: AppSizer.fontSize16,
                      //                     color: AppColor.black,
                      //                     maxLines: 1,
                      //                   ),
                      //                 ),
                      //           SizedBox(width: width * 0.07),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(height: height * 0.018),
                      _buildTextField(
                        'Company Address:',
                        _controller.companyAddressError,
                        _controller.addressController,
                        'Address',
                        false,
                        (value) {
                          // Validate full name field
                          if (_controller.addressController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Address is required';
                          }
                          return null;
                        },
                        "Enter Valid Data",
                        _controller.updateAddress,
                        maxLines: 2,
                      ),
                      _buildTextField(
                        'Eircode :',
                        _controller.eircodeError,
                        _controller.eircodeController,
                        'Eircode',
                        false,
                        (value) {
                          // Validate full name field
                          if (_controller.eircodeController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Data is required'; //
                          } else if (_controller.eircodeController.value.text
                                  .trim()
                                  .length <
                              5) {
                            return 'Enter Valid Data';
                          }
                          return null;
                        },
                        "Enter Valid Data",
                        _controller.updateEir,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z0-9]')),
                          UpperCaseTextFormatter(),
                        ],
                      ),
                      // Commenting for not needing
                      // _buildTextField(
                      //   'Radius (In how many kms of radius you provide services?):',
                      //   _controller.radiusError,
                      //   _controller.radiusController,
                      //   'Service Radius (Km)',
                      //   true,
                      //   (value) {
                      //     // Validate full name field
                      //     if (_controller.radiusController.value.text
                      //         .trim()
                      //         .isEmpty) {
                      //       return 'Radius should at-least 1 characters long';
                      //     }
                      //     return null;
                      //   },
                      //   "Enter Valid Data",
                      //   _controller.updateRadius,
                      //   inputFormatters: [
                      //     FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9-.]'))
                      //   ],
                      // ),
                      _buildTextField(
                        'Business Phone Number :',
                        _controller.phoneError,
                        _controller.phoneNumberController,
                        'Phone Number',
                        true,
                        (value) {
                          // Validate full name field
                          if (_controller.phoneNumberController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Business Phone Number is required';
                          }
                          return null;
                        },
                        "Enter Valid Data",
                        _controller.updatePhone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                      _buildTextField(
                        'Business Email :',
                        _controller.emailError,
                        _controller.emailController,
                        'Email',
                        false,
                        isEmail: true,
                        (value) {
                          // Validate full name field
                          if (_controller.emailController.value.text
                              .trim()
                              .isEmpty) {
                            return 'Email is required';
                          }
                          return null;
                        },
                        "Enter Valid Data",
                        _controller.updateEmail,
                      ),
                      MyTextPoppins(
                        text: 'Choose Service Type',
                        fontSize: AppSizer.fontSize15,
                      ),
                      SizedBox(height: AppSizer.vertical5),
                      Obx(() {
                        final selected = _controller.selectedService.value;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Junk Removal Container
                            GestureDetector(
                              onTap: () =>
                                  _controller.setService("Junk Removal"),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selected == "Junk Removal"
                                        ? AppColor
                                            .mainColor // Cyan border when selected
                                        : Colors.black,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selected == "Junk Removal"
                                      ? AppColor.mainColor.withOpacity(0.1)
                                      : Colors.transparent,
                                ),
                                child: Center(
                                  child: MyTextPoppins(
                                    text: "Junk Removal",
                                    color: selected == "Junk Removal"
                                        ? AppColor.mainColor
                                        : Colors.black,
                                    fontSize: AppSizer.fontSize16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                                height: AppSizer
                                    .vertical10), // Space between options

                            // Skip Hire Container
                            GestureDetector(
                              onTap: () => _controller.setService("Skip Hire"),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selected == "Skip Hire"
                                        ? AppColor
                                            .mainColor // Cyan border when selected
                                        : Colors.black,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selected == "Skip Hire"
                                      ? AppColor.mainColor.withOpacity(
                                          0.1) // Faded cyan when selected
                                      : Colors.transparent,
                                ),
                                child: Center(
                                  child: MyTextPoppins(
                                    text: "Skip Hire",
                                    color: selected == "Skip Hire"
                                        ? AppColor.mainColor
                                        : Colors.black,
                                    fontSize: AppSizer.fontSize16,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                                height: AppSizer
                                    .vertical10), // Space between options

                            // Both Container
                            GestureDetector(
                              onTap: () => _controller.setService("Both"),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 10),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: selected == "Both"
                                        ? AppColor
                                            .mainColor // Cyan border when selected
                                        : Colors.black,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  color: selected == "Both"
                                      ? AppColor.mainColor.withOpacity(
                                          0.1) // Faded cyan when selected
                                      : Colors.transparent,
                                ),
                                child: Center(
                                  child: MyTextPoppins(
                                    text: "Both",
                                    color: selected == "Both"
                                        ? AppColor.mainColor
                                        : Colors.black,
                                    fontSize: AppSizer.fontSize16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }),

                      const SizedBox(height: 10),
                      BusinessHoursSection(),
                      const SizedBox(height: 15),
                      Obx(() {
                        return AuthButton(
                          text: 'Save Details',
                          onPressed: _controller.isButtonEnabled.value
                              ? () {
                                  _controller.saveBusinessDetails();
                                }
                              : null,
                          buttonColor: _controller.isButtonEnabled.value
                              ? AppColor.mainColor
                              : AppColor.greyColor,
                        );
                      }),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        Obx(() => _controller.isLoading.value
            ? Container(
                width: width,
                height: height,
                color: Colors.black.withOpacity(0.5),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.mainColor,
                    // strokeWidth: width * 0.0025,
                  ),
                ),
              )
            : const SizedBox()),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    RxString error,
    TextEditingController controller,
    String hintText,
    bool? isNumeric,
    String? Function(String?)? validator,
    String? warningText,
    ValueChanged<String> onChanged, {
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
    bool? isEmail,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14)),
          const SizedBox(height: 6),
          TextFormField(
            validator: validator ??
                (value) {
                  if (value!.isEmpty) {
                    return 'Please enter some text';
                  }
                  if (warningText != null && value.length < 6) {
                    return warningText;
                  }
                  return null;
                },
            onChanged: onChanged ?? (value) {},
            controller: controller,
            maxLines: maxLines,
            keyboardType:
                isNumeric ?? false ? TextInputType.number : TextInputType.text,
            inputFormatters: inputFormatters,
            textCapitalization: isEmail == true
                ? TextCapitalization.none
                : TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TextStyle(color: AppColor.grey),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(color: AppColor.containerGreyBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppColor.mainColor),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            ),
          ),
          _buildErrorWidget(error)
        ],
      ),
    );
  }

  Widget _buildErrorWidget(RxString error) {
    var controller = Get.put(BusinessDetailsController());
    return Obx(() {
      return error.value.isNotEmpty
          ? Align(
              alignment: Alignment.topLeft,
              child: Text(error.value,
                  textAlign: TextAlign.start,
                  style: const TextStyle(color: Colors.red)),
            )
          : const SizedBox.shrink();
    });
  }
  // Widget _buildUploadButton(double width) {
  //   return Center(
  //     child: SizedBox(
  //       width: width * 0.9,
  //       child: ElevatedButton(
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: AppColor.mainColor,
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(10),
  //             ),
  //             padding: const EdgeInsets.symmetric(vertical: 16),
  //           ),
  //           onPressed: _controller.isLoading.value
  //               ? null
  //               : _controller.saveBusinessDetails,
  //           child: _controller.isLoading.value
  //               ? const CircularProgressIndicator(
  //                   color: AppColor.white,
  //                 )
  //               : MyTextPoppins(
  //                   text: 'Save',
  //                   fontWeight: FontWeight.w600,
  //                   fontSize: 16,
  //                   color: Colors.white)),
  //     ),
  //   );
  // }

  Widget _buildUploadLogoSection() {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Logo', style: GoogleFonts.poppins(fontSize: 14)),
            const SizedBox(height: 6),
            _controller.logoFile.value == null
                ? GestureDetector(
                    onTap: () async {
                      await _controller.pickLogoImage();
                      // if (await PermissionManager.checkStoragePermission()) {
                      //   await _controller.pickLogoImage();
                      // }
                    },
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Colors.teal),
                        Text('Upload logo',
                            style: GoogleFonts.poppins(color: Colors.teal)),
                      ],
                    ),
                  )
                : Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                          image: DecorationImage(
                            image: FileImage(_controller.logoFile.value!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _controller.clearLogo,
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      );
    });
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
