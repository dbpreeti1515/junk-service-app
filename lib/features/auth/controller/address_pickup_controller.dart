// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';
// import '../../../data/services/google_map_services.dart';
// import '../../../utils/utils.dart';
// import 'package:uuid/uuid.dart';

// class AddressPickupController extends GetxController {
//   static AddressPickupController get instance => Get.find();

//   // -- Variables
//   Uuid uuid = const Uuid();
//   TextEditingController addressController = TextEditingController();
//   GlobalKey formKey = GlobalKey<FormState>();
//   RxString userInput = ''.obs;
//   String _sessionToken = '';

//   final RxList addressList = [].obs;
//   final Rx<String> _selectedAddress = ''.obs;
//   final RxInt _selectedIndex = 0.obs;

//   // -- Getters
//   // List get addressList => _addressList;
//   String get selectedAddress => _selectedAddress.value;
//   RxInt get selectedIndex => _selectedIndex;

//   // Add Listener to addressController
//   @override
//   void onInit() {
//     super.onInit();
//     addressController.addListener(() {
//       _onChange();
//     });
//   }

//   // OnChange Address Controller
//   void _onChange() async {
//     if (_sessionToken.isEmpty) _sessionToken = uuid.v4();
//     // Auto Adreess Suggestions
//     addressList.value = await GoogleMapServices.getSuggestions(
//       addressController.text,
//       _sessionToken,
//     );
//   }

//   void setSelectedAdress(BuildContext context, String address) {
//     _selectedAddress.value = address;
//     addressController.text = address;
//   }

//   void clearSelectedAddress() {
//     _selectedAddress.value = "";
//     addressController.text = "";
//   }

//   void setSelectedIndex(int index) {
//     _selectedIndex.value = index;
//     _selectedIndex.refresh();
//   }

//   // Get Address Cordinates
//   Future getAddressCordinates() async {
//     if (_selectedAddress.value.isNotEmpty) {
//       var addresses = await Utils.getCordinates(_selectedAddress.value);
//       final coordinates = addresses.first;

//       return coordinates;
//     }
//   }

//   // Clear All Fields
//   void clearAllFields() {
//     addressController.clear();
//     _selectedAddress.value = '';
//   }
// }
