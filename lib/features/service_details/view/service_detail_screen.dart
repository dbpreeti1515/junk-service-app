import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:junk_removal_provider/utils/components/app_bar/custom_app_bar.dart';
import 'package:junk_removal_provider/utils/constants/app_colors.dart';

import '../../../utils/components/text/my_text.dart';
import '../../auth/view/widgets/auth_button.dart';
import '../controller/service_details_controller.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServiceDetailController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(title: 'Set Your Service Area'),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.02),
                MyTextPoppins(
                  text: 'Help us to match you with jobs in your area.',
                ),
                SizedBox(height: height * 0.02),
                MyTextPoppins(
                    text: 'Select County:', fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.015),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.containerGreyBorder),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Obx(() {
                      return DropdownButtonFormField<String>(
                        key: ValueKey(controller.dropdownKey.value),
                        decoration: InputDecoration(
                          hintText: 'Select your county',
                          border: InputBorder.none,
                        ),
                        value: null,
                        items: controller.countyToRoutingMap.keys
                            .map((county) => DropdownMenuItem(
                                value: county,
                                child: MyTextPoppins(text: county)))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.toggleCounty(value);
                          }
                        },
                      );
                    }),
                  ),
                ),
                Wrap(
                  spacing: 6.0,
                  children: controller.selectedCounties.map((county) {
                    return Chip(
                      side: BorderSide(color: AppColor.mainColor),
                      backgroundColor: AppColor.mainColor,
                      label: MyTextPoppins(
                        text: county,
                      ),
                      labelStyle: TextStyle(color: Colors.white),
                      deleteIcon: Icon(
                        Icons.close,
                        color: Colors.white,
                      ),
                      onDeleted: () => controller.clearCounty(county),
                    );
                  }).toList(),
                ),
                SizedBox(height: height * 0.015),
                controller.selectedCounties.isEmpty
                    ? SizedBox()
                    : MyTextPoppins(
                        text: 'Select Eircode:', fontWeight: FontWeight.w600),
                for (final county in controller.selectedCounties)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      MyTextPoppins(
                          text: county,
                          fontSize: 14,
                          fontWeight: FontWeight.w500),
                      Wrap(
                        spacing: 6.0,
                        children: controller
                            .getAvailableRoutingKeys(county)
                            .map((eir) {
                          final isSelected = controller
                                  .selectedRoutingKeys[county]
                                  ?.contains(eir) ??
                              false;
                          return FilterChip(
                            side: BorderSide(
                                color: isSelected
                                    ? AppColor.mainColor
                                    : AppColor.containerGreyBorder),
                            label: MyTextPoppins(text: eir),
                            selected: isSelected,
                            onSelected: (_) =>
                                controller.toggleRoutingKey(county, eir),
                          );
                        }).toList(),
                      ),
                      Divider(
                        color: AppColor.containerGreyBorder,
                        thickness: 1,
                      )
                    ],
                  ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: MyTextPoppins(text: 'I provide services nation wide'),
                  value: controller.isNationwide.value,
                  onChanged: controller.toggleNationwide,
                ),
              ],
            );
          }),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AuthButton(
            text: 'Save',
            onPressed: () async {
              // print('Selected Counties: ${controller.selectedCounties}');
              // print('Selected Routing Keys: ${controller.selectedRoutingKeys}');
              // print('Nationwide: ${controller.isNationwide.value}');
              await controller.saveServiceDetails(context);
            },
          ),
        ),
      ),
    );
  }
}
