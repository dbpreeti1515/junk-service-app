import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:junk_removal_provider/features/settings/controller/update_business_details_controller.dart';

import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/components/text/my_text.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

import '../../../../controllers/current_user_controller.dart';
import '../../../../data/models/pick_address_argumanent_model.dart';
import '../../../../utils/constants/app_shimmer.dart';
import '../../../../utils/constants/app_sizes.dart';
import '../../../../utils/routing/router.dart';
import '../../../business_management/contoller/business_details_controller.dart';
import '../../../business_management/view/widgets/business_hours_section.dart';
import '../../controller/update_business_details_controller.dart';

class UpdateBusinessDetails extends StatefulWidget {
  const UpdateBusinessDetails({super.key});

  @override
  State<UpdateBusinessDetails> createState() => _UpdateBusinessDetailsState();
}

class _UpdateBusinessDetailsState extends State<UpdateBusinessDetails> {
  final UpdateBusinessDetailsController controller =
      Get.put(UpdateBusinessDetailsController());

  late CurrentUserController curUserController;

  @override
  void initState() {
    super.initState();
    _initializeData(); //
  }

  Future<void> _initializeData() async {
    super.initState();

    curUserController = Get.put(CurrentUserController());
    await curUserController.fetchProviderData();
    var data = curUserController.providerModel.value?.businessInfo;
    var docData = curUserController.providerModel.value?.businessDoc;
    controller.descriptionController.text = data?.companyDescription ?? "";
    controller.address.value = data?.companyAddress ?? "";
    controller.companyNameController.text = data?.companyName ?? "";
    controller.emailController.text = data?.businessEmail ?? "";

    controller.companyLogoUrl.value = data?.companyLogo ?? "";
    controller.eircodeController.text = data?.eirCode ?? "";
    controller.radiusController.text = data?.radius.toString() ?? "";
    controller.phoneNumberController.text = data?.phoneNumber ?? "";

    controller.businessIdUrl.value = docData?.businessId ?? "";
    controller.insuranceIdUrl.value = docData?.insuranceId ?? "";
    controller.wasteCollectionPermitUrl.value =
        docData?.wasteCollectionPermit ?? "";

    controller.businessHours.value['monday']?['open'] =
        data?.businessHours?.monday?.open ?? false;
    controller.businessHours.value['tuesday']?['open'] =
        data?.businessHours?.tuesday?.open ?? false;
    controller.businessHours.value['wednesday']?['open'] =
        data?.businessHours?.wednesday?.open ?? false;
    controller.businessHours.value['monday']?['open'] =
        data?.businessHours?.monday?.open ?? false;
    controller.businessHours.value['thursday']?['open'] =
        data?.businessHours?.thursday?.open ?? false;
    controller.businessHours.value['friday']?['open'] =
        data?.businessHours?.friday?.open ?? false;
    controller.businessHours.value['saturday']?['open'] =
        data?.businessHours?.saturday?.open ?? false;
    controller.businessHours.value['sunday']?['open'] =
        data?.businessHours?.sunday?.open ?? false;

    controller.businessHours.value['monday']?['openingTime'] =
        data?.businessHours?.monday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['tuesday']?['openingTime'] =
        data?.businessHours?.tuesday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['wednesday']?['openingTime'] =
        data?.businessHours?.wednesday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['monday']?['openingTime'] =
        data?.businessHours?.monday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['thursday']?['openingTime'] =
        data?.businessHours?.thursday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['friday']?['openingTime'] =
        data?.businessHours?.friday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['saturday']?['openingTime'] =
        data?.businessHours?.saturday?.openingTime ?? '9:00 AM';
    controller.businessHours.value['sunday']?['openingTime'] =
        data?.businessHours?.sunday?.openingTime ?? '9:00 AM';

    controller.businessHours.value['monday']?['closingTime'] =
        data?.businessHours?.monday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['tuesday']?['closingTime'] =
        data?.businessHours?.tuesday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['wednesday']?['closingTime'] =
        data?.businessHours?.wednesday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['monday']?['closingTime'] =
        data?.businessHours?.monday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['thursday']?['closingTime'] =
        data?.businessHours?.thursday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['friday']?['closingTime'] =
        data?.businessHours?.friday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['saturday']?['closingTime'] =
        data?.businessHours?.saturday?.closingTime ?? '5:00 PM';
    controller.businessHours.value['sunday']?['closingTime'] =
        data?.businessHours?.sunday?.closingTime ?? '5:00 PM';
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Scaffold(
          appBar: CustomAppBar(
            title: 'Business Details',
            showBackButton: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _buildTextField('Company Name :',
                    controller.companyNameController, 'Company Name', false),
                _buildUploadLogoSection(),
                _buildTextField('About the company :',
                    controller.descriptionController, 'Description', false,
                    maxLines: 3),
                Obx(
                  () => InkWell(
                    onTap: () {
                      Get.toNamed(
                        AppRouter.addressPickUp,
                        arguments: PickAddressArgumentModel(
                          onTap: () => controller.setAddress(context),
                          selectedAddress: controller.address.value == ""
                              ? null
                              : controller.address.value,
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                      height: height * 0.06,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColor.containerGreyBorder,
                          width: width * 0.002,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          controller.address.value == ""
                              ? MyTextPoppins(
                                  text: "Address",
                                  fontSize: AppSizer.fontSize18,
                                  color: AppColor.grey,
                                )
                              : SizedBox(
                                  width: width * 0.6,
                                  child: MyTextPoppins(
                                    text: controller.address.value,
                                    fontSize: AppSizer.fontSize16,
                                    color: AppColor.black,
                                    maxLines: 1,
                                  ),
                                ),
                          SizedBox(width: width * 0.07),
                        ],
                      ),
                    ),
                  ),
                ),
                _buildTextField(
                  'Eircode :',
                  controller.eircodeController,
                  'Eircode',
                  false,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]'))
                  ],
                ),
                // _buildTextField(
                //   'Radius (In how many kms of radius you provide services?):',
                //   controller.radiusController,
                //   'Radius',
                //   true,
                //   inputFormatters: [
                //     FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9-.]'))
                //   ],
                // ),
                _buildTextField(
                  'Business Phone Number :',
                  controller.phoneNumberController,
                  'Phone Number',
                  true,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
                _buildTextField('Business Email :', controller.emailController,
                    'Email', false),
                const SizedBox(height: 10),
                UpdateBusinessHoursSection(),
                const SizedBox(height: 15),
                _buildIdSetion('Business ID :', controller.businessIdUrl,
                    controller.businessIdFile),
                _buildIdSetion('Insurance Document :',
                    controller.insuranceIdUrl, controller.insuranceIdFile),
                _buildIdSetion(
                    'Waste Collection Permit :',
                    controller.wasteCollectionPermitUrl,
                    controller.wasteCollectionPermitFile),
                const SizedBox(height: 20),
                _buildUploadButton(width),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        Obx(() => controller.isLoading.value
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
    TextEditingController controller,
    String hintText,
    bool? isNumeric, {
    int maxLines = 1,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            maxLines: maxLines,
            keyboardType:
                isNumeric ?? false ? TextInputType.number : TextInputType.text,
            inputFormatters: inputFormatters,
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
        ],
      ),
    );
  }

  Widget _buildUploadButton(double width) {
    return Center(
      child: SizedBox(
        width: width * 0.9,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: controller.isLoading.value
                ? null
                : controller.updateSaveBusinessDetails,
            child: controller.isLoading.value
                ? const CircularProgressIndicator(
                    color: AppColor.white,
                  )
                : MyTextPoppins(
                    text: 'Save Changes',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.white)),
      ),
    );
  }

  Widget _buildUploadLogoSection() {
    return Obx(() {
      print("-------------------${controller.companyLogoUrl.value}");
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add Logo (Optional)',
                style: GoogleFonts.poppins(fontSize: 14)),
            const SizedBox(height: 6),
            controller.companyLogoUrl.value.isEmpty &&
                    controller.logoFile.value == null
                ? GestureDetector(
                    onTap: () async {
                      await controller.pickLogoImage();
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
                        height: 130,
                        width: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: controller.companyLogoUrl.value.isEmpty
                            ? Image.file(
                                controller.logoFile.value!,
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                controller.companyLogoUrl.value,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, progress) {
                                  if (progress == null) return child;
                                  return CustomShimmer(
                                    height: 130,
                                    width: 130,
                                  );
                                },
                              ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (controller.companyLogoUrl.value.isEmpty) {
                            controller.clearLogo();
                          } else {
                            controller.companyLogoUrl.value = '';
                          }
                        },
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

  Widget _buildIdSetion(String title, RxString businessIdUrl, Rxn<File> file) {
    return Obx(() {
      print("-------------------${businessIdUrl}");
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: GoogleFonts.poppins(
                    fontSize: AppSizer.fontSize16,
                    fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            businessIdUrl.value.isEmpty && file.value == null
                ? GestureDetector(
                    onTap: () async {
                      await controller.pickImage(file);
                    },
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Colors.teal),
                        Text('Upload',
                            style: GoogleFonts.poppins(color: Colors.teal)),
                      ],
                    ),
                  )
                : businessIdUrl.value.isEmpty
                    ? Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Container(
                            //
                            height: 190,
                            width: AppSizer.width * 0.95,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey),
                              image: DecorationImage(
                                image: FileImage(file.value!),
                                fit: BoxFit.fitWidth,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.clearImage(file);
                            },
                            child: Container(
                              margin: EdgeInsets.all(5),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 27,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Container(
                            height: 190,
                            width: AppSizer.width * 0.95,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey),
                              image: DecorationImage(
                                image: NetworkImage(businessIdUrl.value),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => businessIdUrl.value = '',
                            child: Container(
                              margin: EdgeInsets.all(5), //
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 27,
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
